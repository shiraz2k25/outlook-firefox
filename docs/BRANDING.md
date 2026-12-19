# Branding and licence rules

This file lists the rules for the product name, the logo, and the licence.
All work in Phases 3 to 8 must follow these rules.

Short form: **copy the Outlook 2024 layout, but none of Microsoft's assets or name, and none of Mozilla's marks.**

## 1. What we may copy, and what we may not

We may copy:
- The general layout idea: left app rail, folder pane, message list, reading pane, calendar grid.
- Common window behaviour: menus, toolbars, keyboard shortcuts, drag and drop.
- Common words: Mail, Calendar, Contacts, Inbox, Sent, Drafts, Archive, Delete, Search.

We may NOT copy or use:
- Microsoft icons (Fluent icons, Office icons, Windows icons), images, screenshots, or sounds.
- Microsoft fonts (for example Segoe UI). Do not package or bundle them.
- The names "Outlook", "Microsoft 365", "Office", "Windows Mail", or the Microsoft logo in the product.
- Mozilla trademarks: the Thunderbird name and logo, the Firefox name and logo, the Mozilla name and logo, and the "Mozilla Thunderbird" word mark.
- Any asset that suggests Microsoft or Mozilla makes, sponsors, or endorses this app.

A fork does not get trademark rights from the MPL 2.0 licence.
The Thunderbird branding `LICENSE` file says this directly: the files are under MPL 2.0, "you are not granted any trademark rights or licenses to the trademarks of the Mozilla Foundation or any party".

The app must not look like an official Microsoft or Mozilla product.
The layout can be similar. The icons, colours, name, and logo must be ours.

## 2. Product name

The product name is **Stratalook**. The owner chose it on 2026-12-17.
Use "Stratalook" for the app name, window title, About dialog, installer, and repo description.
Before this choice the owner gave Thunderlook, Aerolook, Kestrel and Zephyr. The checks for those names are kept below as history; do not use them.

### 2.0 Name check: Thunderlook (not used)

Checked 2026-12-17. Rejected.

| Check | Result |
| --- | --- |
| Apple App Store (US, iPhone and Mac) | No app named Thunderlook. The iTunes search gave 5 apps, all other names (for example "Oklahoma City Thunder"). |
| Microsoft Store | No app named Thunderlook. The search gave other apps only. |
| Domain `thunderlook.com` | Taken. Registered 2019-02-27, expires 2027-02-27, no web site. |
| Domain `thunderlook.tech` | Taken. Used by Thunderlook Limited, a software company in Hong Kong. |
| Domains `.net`, `.org`, `.app` | No record found. Likely free. Check with a registrar. |
| Trade marks (UK, EU, US registers) | No exact THUNDERLOOK mark. Close live marks in class 9 (software): THUNDERBOOK (EU and UK), THUNDER (UK, filed 2026), Thunder Luck (EU), THUNDERLY (US). |
| Other users of the name | `Vladk-el/ThunderLook` on GitHub is a mail client for computers. Thunderlook Limited is a software company in Hong Kong. |

Result: **pick another name.** The `.com` domain is taken, a small mail client already uses the name, a software company uses the name, and close marks exist for software. Also "Thunder" is close to the Mozilla mark "Thunderbird".

If the owner had still kept Thunderlook, the About dialog and README would have to say "not affiliated with Microsoft or Mozilla", and the owner would have to accept the risks above. Do not use `thunderlook.tech`.

### 2.0b Candidate: Aerolook (checked 2026-12-17)

| Check | Result |
| --- | --- |
| Apple App Store | One app named "AeroLook" on the China store (id6773740068), by AeroPre: aviation weather and flight tools. No Mac app. No AeroLook on the US or UK store search. |
| Microsoft Store | No app named exactly Aerolook. "AeroLookout" exists: a drone flight zone app. |
| Domain `aerolook.com` | Taken. Registered 2013-01-04, expires 2027-01-04. It is listed for sale on HugeDomains. |
| Domains `.net`, `.org` | No record found. Likely free. Check with a registrar. |
| Domains `.app`, `.io`, `.co`, `.tech` | No record found. Likely free. |
| Domains `.co.uk`, `.uk`, `.eu` | Listed as free by TMGuard. |
| Trade marks (UK, EU, US) | No exact AEROLOOK mark. Close live marks: AEROLOOP (US, class 9 software, registered 2024 and filed 2026), AEROLOCK (several classes), AURALOOK. |
| Other use | "Aerolook" is a common word in Brazil for travel clothes. Many small apps and blogs use names like it. |

Result: **usable, with care.** It is better than Thunderlook. It has no big same-type product, no exact trade mark, and several free domains. But the `.com` is for sale (cost likely high), an App Store app named AeroLook exists, and AEROLOOP is a close mark in software. A name with a free `.com` is safer.

### 2.0c Candidates: Kestrel and Zephyr (checked 2026-12-17)

**Kestrel**

| Check | Result |
| --- | --- |
| Apple App Store | Many apps use the name: Kestrel LiNK, Kestrel: Background Bird ID, Kestrel: SSH & Server Manager (Mac), Kestrel: System Monitor (Mac), and more. |
| Microsoft Store | No clear app named Kestrel in the store search. |
| Domains | `kestrel.com` (1994), `.net` (1997) and `.app` are taken. `.co.uk`, `.uk` and `.eu` are taken. |
| Trade marks (UK, EU, US) | 20 live exact KESTREL marks. Several cover class 9 (software), including UK filings of Aug and Jul 2026, EU filings of Aug 2026, and US filings of 2025 and 2026. 99 companies at Companies House use a similar name. |
| Other use (mail products) | Two other desktop email clients use Kestrel: `kestrel.laibe.cc` (Mac, Windows, Linux) and `kestrelinbox.com` (mail, calendar and people for Windows, macOS, Linux). |

Result: **do not use.** Other email clients for Windows use this name, and exact marks cover software.

**Zephyr**

| Check | Result |
| --- | --- |
| Apple App Store | Many apps use the name: Zephyr Connect (kitchen appliances), Zephyr: Rss Reader, Zephyr Weather, Zephyr: AI Calm Companion, and more. |
| Microsoft Store | No app named Zephyr in the store search results. |
| Domains | `zephyr.com` (1994), `.net` (1995) and `.app` are taken. `.co.uk`, `.uk` and `.eu` are taken. `zephyr.io` shows no record. |
| Trade marks (UK, EU, US) | Many live exact ZEPHYR marks. They cover class 9 (US, filed 2025), class 38 telecommunications (UK, 2024), and many other classes. |
| Other use | Zephyr is a large open-source operating system for small devices (Linux Foundation). Other email tools use the name: `zephyrai.app`, `zephyrapp.org`, and a Zulip chat client for Mac. |

Result: **do not use.** The name is very common in software, and exact marks cover software and telecommunications.

Both are common words, so many companies use them. A made-up name is safer for a trade mark and for a `.com` domain.

### 2.0d Chosen name: Stratalook (checked 2026-12-17)

| Check | Result |
| --- | --- |
| Apple App Store | No app named Stratalook on the US or UK store. No Mac app. Other "Strata" apps exist (for example Strata.ca and Strata Title). |
| Microsoft Store | No app named Stratalook. |
| Domain `stratalook.com` | No record found (RDAP 404). Likely free. Check with a registrar. |
| Domains `.net`, `.org` | No record found (RDAP 404). Likely free. |
| Domains `.app`, `.io`, `.co`, `.tech` | No record found. Likely free. |
| Trade marks (UK, EU, US) | No exact STRATALOOK mark. Close marks: STRATALOCK (EU accepted; US registered, construction class 37), STRATLOCK (furniture and metals), Stratbook (EU, class 9 software, 2025), Stratology (UK, class 9 software, 2023), STR.Talk (EU, class 9, 2026). |
| Other use | No email client or large product with this name. "Stratal" is a UK software company, and many "Strata" apps exist. Neither is the same name. |

Result: **chosen by the owner on 2026-12-17.** It is a new word, no mail product uses it, no exact trade mark exists, and `.com`, `.net` and `.org` seem free.

Before public release:
- Register `stratalook.com` and the other domains soon.
- Close marks Stratbook (EU, class 9) and Stratology (UK, class 9) cover software. Before filing our own trade mark, ask a trade mark attorney.

### 2.1 Rules for the name

- One or two words. Short, easy to say, easy to spell.
- Not "Outlook", "Microsoft", "Office", "Windows", "Hotmail", "Bing", "Teams", or any Microsoft mark.
- Not "Thunderbird", "Mozilla", "Firefox", or any Mozilla mark.
- Not the name of another mail client or company (for example "Spark", "Edison Mail", "Postbox").
- Does not imply that Microsoft or Mozilla makes or supports the app.
- Check before the choice: a web search for the name, a check of the App Store and Microsoft Store, a check that the GitHub organisation name and the domain are free, and a basic trademark search in our market.
- Record the choice, date, and reason in this file.

### 2.2 Where the name appears

Change the name in all of these places (Phase 3):
- Branding folder `comm/mail/branding/`: copy or replace the `thunderbird` folder with our own folder. It holds `configure.sh` (`MOZ_APP_DISPLAYNAME`), icons (`.ico`, `.png`, `.icns`), the installer script `branding.nsi`, `VisualElements_*.png`, and the SVG symbol.
- `comm/mail/moz.configure`: values `MOZ_APP_NAME` ("thunderbird"), `MOZ_APP_VENDOR` ("Mozilla"), and `MOZ_APP_ID`. Use our own values.
- Window title, About dialog, taskbar name, Start menu name, installer screens, and executable description.
- Strings that say "Thunderbird" to the user.

Do not edit the upstream Thunderbird files "in place" as a branding method. Keep our branding in our own folder and in our branch `outlook-shell`, so upstream updates stay easy.

### 2.2.1 Identity values in use (2026-12-19)

Set in `comm/mail/moz.configure` on branch `outlook-shell` (commit `0ad0c390`):
- `MOZ_APP_NAME`: `stratalook` (output exe `stratalook.exe`)
- `MOZ_APP_VENDOR`: `Stratalook`
- `MOZ_APP_ID`: `{85ea950b-2aa7-4d4c-9c44-cd89fe52c359}` (new, generated for Stratalook; not shared with Mozilla or Thunderbird)
- `MOZ_APP_BASENAME`: `Stratalook`
- `MOZ_APP_PROFILE`: `Stratalook` (Windows/macOS), `stratalook` (other)
- Windows tile file: `stratalook.VisualElementsManifest.xml` (renamed from `thunderbird.VisualElementsManifest.xml` in our branding folder), packaged as `@MOZ_APP_NAME@.VisualElementsManifest.xml`.

Note: release notes and update URLs still point to `thunderbird.net` hosts; change them when the update server is ready.

### 2.3 Provider names

- "Gmail", "Google", "Hotmail", "Outlook.com", and "Microsoft" may appear only to name the account provider the user signs in to, for example "Sign in with Google" or "Add Outlook.com account".
- Use these names as plain text. Do not use their logos unless the provider's sign-in branding rules allow it. When in doubt, use text only.
- Do not use "Outlook" to describe our own product, window, or feature. Write "Mail", "Calendar", or "Contacts" instead.

## 3. Logo and visual assets

### 3.0 Chosen logo (2026-12-17)

Final logo (2026-12-17, third version). The owner supplied and approved it: a blue eagle with wings around an envelope, with gold accents, over the two-colour "Stratalook" wordmark (navy "Strata", bright blue "look"). The owner assigned it to the project on 2026-12-17. Do not change the logo without the owner's agreement.

Files in this repo:
- `branding/logo/Stratalook-logo.png` — full logo (eagle mark and wordmark), 1024 x 1024 PNG with clear background.
- `branding/logo/Stratalook-icon.png` — eagle mark only, square, 1024 x 1024 PNG. Use it for the app icon.
- `branding/icons/stratalook-{16,22,24,32,48,64,128,256}.png` — app icon sizes, made from the mark.
- `branding/icons/stratalook.ico` — Windows icon with all sizes up to 256 px.

Notes:
- The supplied file had a tagline under the wordmark: "POWERED BY THUNDERBIRD x OUTLOOK INTERFACE". We removed that line from our logo files. It uses the Mozilla mark "Thunderbird" and the Microsoft mark "Outlook", which section 1 and section 2.3 forbid in our own product name, logo and UI.
- The supplied file is a raster image (1024 x 1024) with a clear background, not a vector SVG. There is no SVG master yet. If the owner has one, add it to `branding/logo/`.
- The main colours: navy `#10273F`, bright blue `#07ADD5`, mid blue `#2D72B8` and gold accents.
- Earlier logo versions (the wing-and-envelope mark and the first bird mark) are replaced. Do not use them.
- The wordmark is part of the raster image. We do not have the font file, so do not re-type the name in another font for the logo.
- Do not use the tagline in the app, the installer, the README or the store listing.
- The `.icns` file for macOS is not made yet; the Windows build does not need it.

General rules:

- Make the logo new and original. Assign it to the owner. You may record the author and date in this file.
- Keep the logo source (SVG) and the exported files in the repo.
- Export icons in the sizes the build needs: 16, 24, 22, 32, 48, 64, 128, 256 px PNG, plus `.ico` and `.icns`.
- Replace all Thunderbird artwork: app icons, `default*.png`, `addressbook.ico`, `TB-symbolic.svg`, `VisualElements_*.png`, `background.png`, splash and installer images.
- Use our own icon style and colour palette. Do not trace, recolor, or crop Microsoft or Mozilla icons.
- Use only fonts that are open-licensed or already on Windows as system fonts. Do not bundle Microsoft fonts. If we bundle a font, it must have a licence that allows redistribution (for example SIL OFL), and the licence file must go in the repo.
- Third-party images, icons, and fonts need a licence that allows our use. Record each one with its source and licence in the repo.

## 4. Licence rules (MPL 2.0)

- The project uses the Mozilla Public License 2.0. The full text is in `LICENSE`.
- Every new source file gets the short MPL 2.0 header:
  ```
  /* This Source Code Form is subject to the terms of the Mozilla Public
   * License, v. 2.0. If a copy of the MPL was not distributed with this
   * file, You can obtain one at http://mozilla.org/MPL/2.0/. */
  ```
  Use the comment style of the file type.
- Keep the MPL 2.0 headers and Mozilla copyright notices in all upstream files. Do not remove them.
- Our changes go on the public fork branch `outlook-shell`. All of our versions are kept there.
- When we give a build to another person, MPL 2.0 requires us to tell them how to get the source. Put the source repository link in the About dialog and in the installer or release notes.
- Keep the licence notices of third-party code that Thunderbird ships. Do not hide or remove the About licence page.
- The About dialog must show: our product name and version, a copyright line for the fork, the MPL 2.0 notice, and a link to <https://github.com/shiraz2k25/outlook-firefox> and the source fork.
- New third-party code or assets must have a licence compatible with MPL 2.0 (for example MPL 2.0, MIT, BSD, Apache 2.0, or SIL OFL for fonts). Add them to a list with source and licence. Do not add GPL-only or "all rights reserved" files.
- Do not use the name "Outlook", "Microsoft", or "Mozilla" in the GitHub repo description in a way that suggests an official product. Write "fork of Thunderbird" and "not affiliated with Microsoft or Mozilla".

## 5. Checklist before the first public build

- [x] Product name chosen and recorded in this file (Stratalook; checks in section 2.0d).
- [ ] No "Outlook", "Microsoft", "Thunderbird", "Firefox", or "Mozilla" mark in the app UI, icon, installer, or window title.
- [x] Our own logo and icons in all sizes. No Mozilla artwork left. (Done for the app build on 2026-12-18: folder `comm/mail/branding/stratalook` in branch `outlook-shell`, commit `e2e150d1`. Installer is not checked yet.)
- [ ] No Microsoft or Mozilla images, icons, fonts, or sounds in the repo.
- [ ] No Microsoft fonts bundled.
- [ ] MPL 2.0 headers on our new files, and upstream notices unchanged.
- [ ] About dialog shows our name, MPL 2.0 notice, source link, and "not affiliated with Microsoft or Mozilla".
- [ ] Source fork is public and has our branch.
- [ ] README and repo description say "fork of Thunderbird" and "not affiliated with Microsoft or Mozilla".

## 6. Decision record

| Item | Value | Date |
| --- | --- | --- |
| Product name | Stratalook (chosen by owner; checks in section 2.0d) | 2026-12-17 |
| Logo author / source | Supplied and approved by the owner (final, 2026-12-17); files in `branding/` (section 3.0) | 2026-12-17 |
| Licence | MPL 2.0 (`LICENSE`) | 2026-12-17 |
