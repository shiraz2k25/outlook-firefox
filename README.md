# Stratalook — build notes

This repository keeps the setup files and notes for our own Windows email client.
The product name is Stratalook. The client is a fork of Mozilla Thunderbird with an Outlook 2024 style layout.
The fork keeps the Mozilla Public License 2.0 (MPL 2.0). We publish all our changes.

Repository: https://github.com/shiraz2k25/outlook-firefox

This file is for Phase 1: build environment and first unmodified build.
It records the tools, versions, and steps that we used on 2026-12-17.

## 1. Base source

| Part | Source | Branch | Commit | Version |
| --- | --- | --- | --- | --- |
| Firefox (source root) | https://github.com/mozilla-firefox/firefox | `release` | `298875c76e` | 162.0.2 |
| Thunderbird (`comm/`) | https://github.com/thunderbird/thunderbird-desktop | `release` | `ad69e0a0` | 162.0.1 |

Both repositories are shallow clones (`--depth 1 --single-branch`).
Thunderbird lives in the `comm/` folder inside the Firefox source root.
We cloned them into `C:\tb-fork\source`.

## 2. Machine

- Windows 11 (x64), `LongPathsEnabled=1`
- 31.8 GB RAM, 12 logical CPU cores, 295 GB free on `C:`

## 3. Tools and versions

### Installed before setup

| Tool | Version |
| --- | --- |
| Git | 2.56.0.windows.2 |
| Node.js | v26.14.0 |
| Python | 3.14.6 |
| Rust (`rustc`, `cargo`) | 1.100.1 (`rustc 1.100.1 20ddd0171 2026-11-25`) |
| Visual Studio 2022 Community | 17.14.45 |
| MSVC toolset | 14.44.35207 |
| Windows SDK | 10.0.26100.0 |
| winget | present |

### Installed for Mozilla builds

| Tool | Version / location | Installed by |
| --- | --- | --- |
| MozillaBuild | latest, `C:\mozilla-build` | manual silent install |
| Clang (`clang-cl`) | 22.1.8, `%USERPROFILE%\.mozbuild\clang` | `mach bootstrap` |
| MSVC toolset (extra) | 14.51.36231 | `mach bootstrap` |
| Windows SDK (extra) | 10.0.28000.0 | `mach bootstrap` |
| Python for `mach` | 3.12.10 (inside MozillaBuild) | MozillaBuild |

`mach bootstrap` also installed these helper tools in `%USERPROFILE%\.mozbuild`:
mozmake, nasm, node, nsis, cbindgen, 7zz, dump_syms, fix-stacks, glean, profiler-cli,
searchfox-cli, socorro-cli, stmo-cli, treeherder-cli, webspec-index.

## 4. Setup steps

1. Check the machine and tools listed above.
2. Install MozillaBuild to `C:\mozilla-build`.
   Run the installer with `Start-Process ... /S` from PowerShell.
   Running the `.exe` directly gave "Permission denied".
3. Clone the sources into `C:\tb-fork\source`:
   - Firefox `release` into `source\`
   - Thunderbird `release` into `source\comm\`
   The full log is in `clone.log`.
4. Run `mach bootstrap` (log in `bootstrap.log`, ends with `BOOTSTRAP_EXIT=0`):
   ```
   ./mach bootstrap --application-choice='Firefox for Desktop'
   ```
   Note: bootstrap overwrote `source\mozconfig` with an empty file.
   We wrote our `mozconfig` again after bootstrap.
5. Create `C:\tb-fork\source\mozconfig`:
   ```
   # Build Thunderbird from the comm/ subdirectory.
   ac_add_options --enable-project=comm/mail

   # Release-style build with optimization; no debug build.
   ac_add_options --enable-optimize
   ac_add_options --disable-debug

   # Put build output next to the source tree.
   mk_add_options MOZ_OBJDIR=@TOPSRCDIR@/obj-tb
   ```
6. Run the build (see below).

## 5. Build command

We run all `mach` commands from Git Bash through small `.bat` files in `scripts\`.
Direct `cmd` calls with nested quotes failed from Git Bash.

Build wrapper — `scripts\moz-build.bat`:
```bat
@echo off
set USE_MINTTY=0
call "C:\mozilla-build\start-shell.bat" -no-start -defterm -here -c "cd /c/tb-fork/source && ./mach build" > C:\tb-fork\build.log 2>&1
echo BUILD_EXIT=%ERRORLEVEL% >> C:\tb-fork\build.log
```

Start it from Git Bash:
```bash
cmd.exe //c "C:\tb-fork\scripts\moz-build.bat"
```

- The build log is `C:\tb-fork\build.log`.
- The last line of a finished build is `BUILD_EXIT=<code>`. `0` means success.
- Configure took about 51 s; compile uses 12 parallel jobs and took more than 1 hour on this machine.
- `mach` prints a harmless `pyyaml` dependency warning. The build continues.

Other scripts:
- `scripts\moz-bootstrap.bat` — rerun bootstrap (writes `bootstrap.log`).
- `scripts\moz-test.bat` — check the MozillaBuild shell environment.
- `scripts\moz-bootstrap-help.bat` — show `bootstrap` help.

## 6. Build output and run

- Object folder: `C:\tb-fork\source\obj-tb`
- Program folder: `C:\tb-fork\source\obj-tb\dist\bin`
- Program: `thunderbird.exe`

To start the unmodified build, run in the MozillaBuild shell:
```
cd /c/tb-fork/source && ./mach run
```
Or start `source\obj-tb\dist\bin\thunderbird.exe` directly.

## 7. Status

### Phase 2: source fork (2026-12-18)

- Fork: <https://github.com/shiraz2k25/thunderbird-desktop> (made from `thunderbird/thunderbird-desktop`).
- Work branch: `outlook-shell`, based on `fork/release` (`92a329ca3b`), pushed to the fork.
- `origin` stays the read-only Mozilla remote. `git push` goes to `fork`.

### Phase 3: first branding step (2026-12-18)

- Build option: `ac_add_options --with-branding=comm/mail/branding/stratalook` in `source\mozconfig`.
- New folder `comm/mail/branding/stratalook` in the fork branch `outlook-shell` (commit `e2e150d1`).
  It holds our display name, brand strings, logo, app icons, About dialog style and installer images.
  The Mozilla branding files in `comm/mail/branding/thunderbird` are not changed.
- `comm/mail/app/module.ver`: Windows version info now says Stratalook, our copyright and "not affiliated" notice.
- `comm/mail/base/content/aboutDialog.xhtml`: Mozilla donation and community links removed; adds our fork notice, MPL 2.0 line and links to the source and notes repos.
- Build result: `BUILD_EXIT=0`. The window title shows "Home - Stratalook". The exe version info shows ProductName, FileDescription and CompanyName = Stratalook. The About dialog was not opened in a visual check.
- App identity (2026-12-19, commit `0ad0c390`): `comm/mail/moz.configure` now sets `MOZ_APP_NAME=stratalook`, `MOZ_APP_VENDOR=Stratalook`, `MOZ_APP_ID={85ea950b-2aa7-4d4c-9c44-cd89fe52c359}`, `MOZ_APP_BASENAME=Stratalook`, `MOZ_APP_PROFILE=Stratalook` (non-enterprise). The Windows VisualElements file is renamed to `stratalook.VisualElementsManifest.xml` and packaged as `@MOZ_APP_NAME@.VisualElementsManifest.xml`.
- Release channel: `ac_add_options --enable-update-channel=release` added to `mozconfig` (2026-12-19).
- Build result: `BUILD_EXIT=0` (full rebuild, 81 min). Output exe is `stratalook.exe`; `application.ini` has `Vendor=Stratalook`, `Name=Stratalook`, `Profile=Stratalook`, our ID. Exe version info: ProductName, FileDescription, CompanyName = Stratalook.
- Runtime check with a fresh profile: window title `Home - Stratalook`. About dialog title `About Stratalook`; it shows Stratalook, version 162.0.1, `release` channel, fork/MPL notice and links.
- Link cleanup (2026-12-19, commit `b82fa48e`): account hub footer now shows only Support (our GitHub issues) and Release notes; Donate and Privacy links removed. The old Release notes link used `live.thunderbird.net` because default pref files load in reverse alphabetical order, so `stratalook-branding.js` loaded before `all-thunderbird.js`. The pref file is now `pref/00-stratalook-branding.js` (commit `b0f25e4e`), and it loads last. `app.releaseNotesURL` now points to `https://github.com/shiraz2k25/thunderbird-desktop/releases`. Branding `LICENSE` rewritten.
- Window shell (2026-12-19, commit `2bda9efd`): top bar shows `Stratalook / <area>` (Mail, Calendar, Contacts) beside the search box, with an account avatar button that opens Account Hub. App rail shows only Mail, Calendar and Contacts, in that order (order set by CSS). Rail button tooltips and aria-labels renamed to Mail, Calendar and Contacts (commit `202a67ea`). Rail collapse button and tab strip hidden (commits `d59c6198`, `0b3e0a3b`). Files: `comm/mail/base/content/stratalookShell.js`, `comm/mail/themes/shared/mail/stratalookShell.css`, plus edits in `unifiedToolbarTemplates.inc.xhtml`, `messenger.xhtml`, `base/jar.mn`, `themes/shared/jar.inc.mn`, `messenger.ftl`. Runtime check with a fresh profile: top bar, rail order, area name change on space switch, and avatar button to Account Hub.
- Still open: `MOZ_APPUPDATE_HOST` is still `aus.thunderbird.net` (kept by user decision); `comm/mail/config/whats_new_page.yml` still uses `live.thunderbird.net`. Help links in email setup forms now point to GitHub issues. Rail collapse button and tab strip are hidden. Installer branding is Phase 8.

### Phase 4: OAuth2 (2026-12-19)

- Thunderbird's OAuth2 infrastructure is reused (`OAuth2Providers.sys.mjs`, `OAuth2.sys.mjs`, account creation templates).
- Client IDs and secrets replaced with placeholder constants in `comm/mailnews/base/src/OAuth2Providers.sys.mjs`:
  - `YOUR_GOOGLE_CLIENT_ID` (issuer `accounts.google.com`)
  - `YOUR_GOOGLE_CLIENT_SECRET` (issuer `accounts.google.com`)
  - `YOUR_MS_CLIENT_ID` (issuer `login.microsoftonline.com`)
- Google scopes: `https://mail.google.com/`, `.../auth/calendar`, `.../auth/carddav` (stock Thunderbird scopes).
- Microsoft scopes: `IMAP.AccessAsUser.All`, `POP.AccessAsUser.All`, `SMTP.Send`, `offline_access` (stock Thunderbird scopes).
- Microsoft has no client secret (desktop public client).
- Steps to register own OAuth apps are documented in `docs/OAUTH.md`.
- User must register OAuth apps with Google and Microsoft, then fill in the placeholder values locally.
- Account setup UI already supports OAuth2 sign-in via external browser (Google uses PKCE, Microsoft does not use PKCE in Thunderbird's code).

| Phase | State |
| --- | --- |
| 1. Build environment and first unmodified build | Build done (`BUILD_EXIT=0`, 118 min); `thunderbird.exe` starts with a test profile |
| 2. Put fork on GitHub | Done (2026-12-18): fork `shiraz2k25/thunderbird-desktop` made from `thunderbird/thunderbird-desktop` `release` (`92a329ca`); branch `outlook-shell` created and pushed |
| 3. Branding and shell | In progress: branding folder `comm/mail/branding/stratalook`, app identity (exe `stratalook.exe`, profile Stratalook), link cleanup and first window shell (top bar with app title, area name, search, account avatar; app rail with Mail, Calendar, Contacts) are in the build. Installer branding is next (Phase 8) |
| 4. OAuth2 (Gmail, Hotmail) | In progress: OAuth client IDs and secrets replaced with placeholder constants in `OAuth2Providers.sys.mjs` (`YOUR_GOOGLE_CLIENT_ID`, `YOUR_GOOGLE_CLIENT_SECRET`, `YOUR_MS_CLIENT_ID`). User must register own OAuth apps per `docs/OAUTH.md` and fill in values. |
| 5. Contacts | Not started |
| 6. Calendar | Not started |
| 7. Integrate and polish | Not started |
| 8. Windows installer and releases | Not started |

## 8. Folder layout

```
C:\tb-fork\
  README.md            this file
  LICENSE              Mozilla Public License 2.0 (full text)
  .gitignore           keeps source, build output and logs out of git
  mozconfig            copy of source\mozconfig, kept for new setups
  clone.log            log of the source clone
  bootstrap.log        log of mach bootstrap
  build.log            log of mach build
  scripts\             .bat wrappers for MozillaBuild commands
  source\              Firefox source root (release)
  source\comm\         Thunderbird source (release)
  source\mozconfig     build configuration
  source\obj-tb\       build output
```
