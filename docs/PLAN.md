# Product plan — Outlook-style mail client fork

This plan lists the screens, the first working version, and the out-of-scope items.
It is a guide for Phases 3 to 8 of the project.

## 1. Product summary

- A native Windows 10/11 desktop email client, forked from Mozilla Thunderbird.
- Layout and feel follow Microsoft Outlook 2024: left app rail, folder pane, message list, reading pane.
- Copy the layout only. Do not use Microsoft icons, fonts, images, or the name "Outlook".
- Supports Gmail and Hotmail/Outlook.com with OAuth2 sign-in.
- Covers three areas: Mail, Contacts, and Calendar.
- Licence: Mozilla Public License 2.0 (MPL 2.0). Publish all changes.
- Windows 10/11 x64 only.

## 2. Main window layout

One main window holds all screens. It has these fixed parts:

- **Top bar:** app title, current area name, search box, account avatar.
- **App rail (left):** three buttons: Mail, Calendar, Contacts. One button is active.
- **Work area (right):** the active screen.

Dialog windows are used for compose, edit contact, edit event, and settings.

## 3. Screens

### 3.1 Mail

| # | Screen | Content | Main actions |
| --- | --- | --- | --- |
| M1 | Welcome / Sign in | Choose provider: Gmail or Hotmail/Outlook.com. Start OAuth2 sign-in in the browser. Show progress and errors. | Sign in, try again, cancel |
| M2 | Inbox (main mail screen) | Folder pane (Inbox, Sent, Drafts, Archive, Deleted, Junk, custom folders), message list (sender, subject, preview, time, read mark, flag), reading pane (message body, headers, attachments) | Open message, reply, reply all, forward, delete, archive, flag, mark read/unread, move to folder, refresh |
| M3 | Compose | Separate window. To, Cc, Bcc, Subject, body editor, attachment list, send status | Send, save draft, discard, add/remove attachment |
| M4 | Search results | Results for the top-bar search box: list of matching messages. Open a result in the reading pane. | Open, clear search, search in folder |
| M5 | Account settings | List of accounts, add account, remove account, sign in again, account details (name, address, provider) | Add, remove, re-sign in, close |

Notes:
- The reading pane can be on the right (default) or at the bottom.
- Folder sync is read and write for Gmail and Outlook.com through the provider API or Thunderbird's existing mail engine.

### 3.2 Contacts

| # | Screen | Content | Main actions |
| --- | --- | --- | --- |
| C1 | Contacts (main screen) | Contact list (name, email, phone), search box, selected contact card with details | Select, search, new contact, edit, delete |
| C2 | Contact editor | Form: first name, last name, email(s), phone(s), company, job title, notes, contact photo | Save, cancel, delete |

Notes:
- Contacts come from the connected Google or Microsoft account.
- A local address book is available when no account is connected.

### 3.3 Calendar

| # | Screen | Content | Main actions |
| --- | --- | --- | --- |
| K1 | Calendar (main screen) | Toolbar (Today, previous, next, view switch), mini month, calendar list with check boxes and colors, main grid | Switch view (Day, Week, Month, Agenda), move date range, show or hide a calendar, open event, new event |
| K2 | Event editor | Title, calendar, start, end, all-day check box, location, description, reminder time | Save, delete, cancel |
| K3 | Calendar settings | List of calendars from the connected account, color, show/hide, add calendar | Toggle, choose color, close |

Views in K1:
- **Day:** one day, hour rows.
- **Week:** seven days, hour rows.
- **Month:** month grid with event chips.
- **Agenda:** list of coming events.

Notes:
- Calendar data comes from Google Calendar and Microsoft Outlook calendar.
- Reminders show a small popup window at the set time.

### 3.4 Shared dialogs

| # | Screen | Content |
| --- | --- | --- |
| S1 | About | App name, version, MPL 2.0 licence notice, link to source repository |
| S2 | Error / reconnect | Shown when sign-in expires or the network is down. Retry and re-sign-in buttons. |

## 4. First working version (v0.1)

The first working version is a Windows x64 build with our own name and icon.
It is ready when all items below work on one Windows 10 or Windows 11 PC.

### 4.1 Must work

1. Install and start the app on Windows 10/11 x64.
2. Sign in to one Gmail account and one Hotmail/Outlook.com account through OAuth2.
3. Mail:
   - See folders and message lists for both accounts.
   - Open and read messages, including attachments.
   - Compose, reply, reply all, and forward. Send with and without attachments.
   - Save drafts. Delete, archive, flag, and mark messages read or unread.
   - Move messages to folders. Create, rename, and delete folders.
   - Basic search in the current account.
4. Contacts:
   - List, search, and open contacts from both providers.
   - Create, edit, and delete contacts. Changes go to the provider.
5. Calendar:
   - Day, Week, Month, and Agenda views for both providers.
   - Create, edit, and delete events. Changes go to the provider.
   - All-day events, reminders, and multiple calendars with colors.
6. Look and feel:
   - Main window uses the Outlook 2024 layout described in section 2.
   - No Microsoft icons, fonts, images, or names are used.
   - App name, icon, and About box show our own product, not Mozilla or Microsoft marks.
7. Data safety:
   - Tokens are stored in the Windows credential store, not in plain files or logs.
   - Removing an account deletes its local data after a confirmation prompt.
8. Licence:
   - About box and repository show the MPL 2.0 notice.
   - Source for the released build is public.

### 4.2 Allowed to be simple in v0.1

- English only.
- One account per provider is enough to test. More accounts are allowed if the code supports them.
- Simple text editor for message body. No rich formatting toolbar yet.
- Simple search. No advanced search builder.
- One reminder time per event. No repeat rules in the editor.
- No meeting invitations or attendee replies yet.

### 4.3 Acceptance checks

- A new user can install the app, sign in with Gmail, send a mail, and see it in Sent.
- A new user can sign in with Hotmail, create an event, and see it in Outlook on the web.
- A new user can add a contact, and see it in Google Contacts or Outlook contacts.
- The app starts with no console window and uses the product icon in the taskbar.
- All tests pass on a clean Windows 11 machine that never had Thunderbird.

## 5. Out of scope

These items are NOT in v0.1:

- Providers other than Gmail and Hotmail/Outlook.com (no Exchange, IMAP, POP, Yahoo, iCloud).
- Sign-in without OAuth2.
- Mobile apps, macOS, Linux, Windows on ARM, 32-bit Windows.
- Auto-update, crash reporting, telemetry, and analytics.
- Dark mode, themes, and add-ons.
- Calendar invitations, attendee replies, free/busy lookup, and calendar sharing.
- Tasks and to-do lists.
- Contact groups and mailing lists.
- Repeat event rules and multiple reminders per event.
- Rich text formatting, inline images, and mail merge.
- Rules, filters, and advanced search.
- Import or migration from Outlook or Thunderbird profiles.
- Localisation to languages other than English.
- Cloud attachments and file sharing links.
- "Outlook", "Microsoft", "Gmail" logos or brand marks in the app UI beyond the provider name in account settings.
- Automatic sync in the background when the app is closed.

## 6. Phase map

| Phase | Result |
| --- | --- |
| 1. Build environment | Unmodified Thunderbird builds and runs |
| 2. GitHub fork | Notes repo and source fork on GitHub, work branch ready |
| 3. Branding and shell | Main window layout, app rail, our name and icon |
| 4. OAuth2 | Gmail and Hotmail sign-in with our own OAuth apps |
| 5. Contacts | Screens C1 and C2 for both providers |
| 6. Calendar | Screens K1 to K3 for both providers |
| 7. Integrate and polish | Screens M1 to M5 together, fixes from acceptance checks |
| 8. Installer and releases | Windows installer, version 0.1 release on GitHub |

## 7. Risks that need early action

- **Google OAuth review:** Gmail mail scopes need Google review when other people use the app. The review can take weeks. Start the app registration in Phase 4.
- **Microsoft Graph:** Contacts and calendar for Hotmail need a Microsoft Graph component. Register the app early and test the sign-in with stock Thunderbird.
- **Branding:** Pick the final product name and icon before Phase 3. A rename later touches many files.
- **Licence:** Keep every change in the public repositories and keep MPL 2.0 notices.
