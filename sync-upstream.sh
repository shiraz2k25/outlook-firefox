#!/usr/bin/env bash
# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.
#
# sync-upstream.sh
# Fetch the upstream remote, then merge upstream/esr128 into main.
# If the merge fails, print the list of conflicted files.
#
# Usage:
#   ./sync-upstream.sh
#
# Optional overrides:
#   UPSTREAM_REMOTE=upstream UPSTREAM_BRANCH=esr128 LOCAL_BRANCH=main ./sync-upstream.sh
#
# Example for a fork on Ubuntu:
#   git remote add upstream https://github.com/shiraz2k25/thunderbird-desktop.git
#   ./sync-upstream.sh

set -u

UPSTREAM_REMOTE="${UPSTREAM_REMOTE:-upstream}"
UPSTREAM_BRANCH="${UPSTREAM_BRANCH:-esr128}"
LOCAL_BRANCH="${LOCAL_BRANCH:-main}"

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  die "Run this script inside a Git repository."
fi

if ! git remote get-url "$UPSTREAM_REMOTE" >/dev/null 2>&1; then
  die "Remote '$UPSTREAM_REMOTE' does not exist. Add it first: git remote add $UPSTREAM_REMOTE <url>"
fi

# A merge needs a clean working tree, or local changes could get mixed in.
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  die "The working tree has uncommitted changes. Commit or stash them, then run the script again."
fi

if ! git show-ref --verify --quiet "refs/heads/$LOCAL_BRANCH"; then
  die "Local branch '$LOCAL_BRANCH' does not exist."
fi

echo "Fetching $UPSTREAM_REMOTE ..."
if ! git fetch "$UPSTREAM_REMOTE"; then
  die "git fetch $UPSTREAM_REMOTE failed."
fi

if ! git show-ref --verify --quiet "refs/remotes/$UPSTREAM_REMOTE/$UPSTREAM_BRANCH"; then
  die "Branch '$UPSTREAM_REMOTE/$UPSTREAM_BRANCH' was not found after fetch."
fi

echo "Switching to $LOCAL_BRANCH ..."
if ! git switch "$LOCAL_BRANCH"; then
  die "Could not switch to branch '$LOCAL_BRANCH'."
fi

echo "Merging $UPSTREAM_REMOTE/$UPSTREAM_BRANCH into $LOCAL_BRANCH ..."
git merge --no-edit "$UPSTREAM_REMOTE/$UPSTREAM_BRANCH"
merge_status=$?

if [ "$merge_status" -eq 0 ]; then
  echo "Merge complete. No conflicts."
  exit 0
fi

echo
echo "Merge failed (exit code $merge_status). Conflicted files:"
conflicts="$(git diff --name-only --diff-filter=U)"
if [ -n "$conflicts" ]; then
  printf '%s\n' "$conflicts"
else
  echo "(No conflicted files reported. Read the git messages above.)"
fi

echo
echo "Fix the conflicts, then run: git add <files> && git commit"
exit "$merge_status"
