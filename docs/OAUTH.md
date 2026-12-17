# OAuth 2.0 setup — our own Google and Microsoft apps

This note has the steps to register our own OAuth apps for the fork.
Do not use Mozilla's client IDs. The fork must have its own apps.

Values marked with `<...>` are filled in from the provider consoles.
Never commit real client secrets to a public repository.

## 1. How the app signs in

- The app is a desktop (native) app. It is a "public client", so no secret can be kept safe on disk.
- Sign-in runs in the **external browser** (the user's default browser), not inside the app window.
- After sign-in, the browser returns to an HTTP listener on the local machine at `http://127.0.0.1` with a random free port.
  Thunderbird already does this (`OAuth2.sys.mjs`, default `http://127.0.0.1`).
- Flow: Authorization Code. Google uses PKCE. Microsoft does not use PKCE in Thunderbird's current code.
- Tokens go to the Windows credential store. The refresh token is the long-life token.

## 2. Google (Gmail, Google Calendar, Google Contacts)

### 2.1 Steps

1. Open <https://console.cloud.google.com/> and create a project, for example `outlook-firefox`.
2. In **APIs & Services > Library**, enable these APIs:
   - Gmail API
   - Google Calendar API
   - Google People API (contacts; skip if we keep Thunderbird's CardDAV address book, which uses the `carddav` scope)
3. In **Google Auth Platform > Branding** (or **OAuth consent screen**), choose user type **External**.
   Fill in app name, user support email, developer contact email.
4. In **Google Auth Platform > Audience**, keep status **Testing** while we develop.
   Add test users: our own Gmail address and any other tester (max 100).
5. In **Google Auth Platform > Clients** (Credentials), click **Create client**.
   - Application type: **Desktop app**
   - Name: `outlook-firefox desktop`
6. No redirect URI must be typed for a Desktop app client. Google accepts the loopback redirect `http://127.0.0.1:<random port>` for this client type.
   If the console asks for one, add `http://127.0.0.1`.
7. Copy the client ID and client secret to the app's config.
8. In the fork, set our Google values in `comm/mailnews/base/src/OAuth2Providers.sys.mjs` (issuer `accounts.google.com`):
   - `clientId`: `<google-client-id>`
   - `clientSecret`: `<google-client-secret>`
   - keep `authorizationEndpoint` = `https://accounts.google.com/o/oauth2/auth`
   - keep `tokenEndpoint` = `https://www.googleapis.com/oauth2/v3/token`
   - keep `usePKCE: true`, `useExternalBrowser: true`
   - `issuerIdentifier`: `https://accounts.google.com`
9. Test sign-in with a Gmail test user. If a "Google hasn't verified this app" warning shows, click **Advanced > Continue** (this is normal in Testing).

### 2.2 Scopes

One sign-in can ask for all scopes below (one token for mail, calendar, contacts).

| Scope | Use | Class |
| --- | --- | --- |
| `openid` | Sign-in identity | basic |
| `email` | Email address | basic |
| `profile` | Name and picture | basic |
| `https://mail.google.com/` | Full Gmail access for IMAP, POP, SMTP, read and write | restricted |
| `https://www.googleapis.com/auth/calendar` | Read and write Google Calendar | sensitive |
| `https://www.googleapis.com/auth/contacts` | Read and write Google Contacts (People API) | sensitive |
| `https://www.googleapis.com/auth/carddav` | Only if we keep Thunderbird's CardDAV address book | sensitive |

Notes:
- Thunderbird's stock Google scopes use `https://mail.google.com/`, `.../auth/calendar`, `.../auth/carddav`.
- If we use our own Graph-style module for contacts instead of CardDAV, use `.../auth/contacts` (or `contacts.readonly` if we only read).

### 2.3 Google review limits and rules

- **Testing status (External):** max 100 test users. Only users in the test list can sign in.
- **7-day refresh token limit:** while the app is in Testing and asks for sensitive or restricted scopes, refresh tokens expire after 7 days. The user must sign in again each week. This is normal in development.
- **Unverified production:** sensitive scopes show the "unverified app" warning. There is a 100-user cap until Google verifies the app.
- **Sensitive scopes (Calendar, Contacts):** need Google verification before production use by other people. Verification is a review of the app and its privacy policy. It does not need a security company. It can take days to weeks.
- **Restricted scopes (`https://mail.google.com/`, Gmail API scopes):** need Google verification **and** a CASA security assessment (an independent security review, Tier 2 or 3). This is an annual cost and can take weeks to months. Plan for this before a public release.
- **Internal user type:** only for Google Workspace domains we own. It skips review, but only our own domain users can sign in.
- **For verification, prepare:** app homepage, privacy policy URL, terms of service URL, demo video of the sign-in flow, and a written reason for each scope.
- **Recommendation for v0.1:** stay in Testing with our own accounts. Start verification and the CASA review early, before release to other people.

## 3. Microsoft (Hotmail / Outlook.com, calendar, contacts)

### 3.1 Steps

1. Open <https://portal.azure.com/> > **Microsoft Entra ID > App registrations > New registration** (or <https://entra.microsoft.com/>).
2. Name: `outlook-firefox`.
3. Supported account types:
   - **Personal Microsoft accounts only** for Hotmail / Outlook.com only, or
   - **Accounts in any organizational directory and personal Microsoft accounts** if we later want work accounts too.
4. Redirect URI:
   - Platform: **Mobile and desktop applications**
   - Add `http://localhost`
   - Add `http://127.0.0.1`
   - Add `https://login.microsoftonline.com/common/oauth2/nativeclient` (shown by the portal; not used by Thunderbird's flow, harmless to keep).
5. Click **Register**. Copy the **Application (client) ID**.
6. Client secret: **none**. Desktop apps are public clients. Do not create a secret.
7. In **Authentication**, keep the app as a public client. "Allow public client flows" can stay off; the loopback redirect does not need it.
8. In **API permissions**, add **delegated** Microsoft Graph permissions:
   - `openid`, `email`, `profile`, `offline_access`
   - `User.Read`
   - `Mail.ReadWrite`
   - `Mail.Send`
   - `MailboxFolder.ReadWrite`
   - `Contacts.ReadWrite`
   - `Calendars.ReadWrite`
   - If we reuse Thunderbird's IMAP/SMTP engine for mail, also add:
     - `https://outlook.office.com/IMAP.AccessAsUser.All`
     - `https://outlook.office.com/SMTP.Send`
   - `POP.AccessAsUser.All` only if we enable POP.
9. In the fork, set our Microsoft client ID in `comm/mailnews/base/src/OAuth2Providers.sys.mjs` (issuer `login.microsoftonline.com`):
   - `clientId`: `<microsoft-client-id>`
   - endpoints stay `https://login.microsoftonline.com/common/oauth2/v2.0/authorize` and `.../token`
   - keep `useExternalBrowser: true`
10. Test sign-in with a Hotmail or Outlook.com test account.

### 3.2 Scopes summary

| Scope | Use |
| --- | --- |
| `offline_access` | Gives a refresh token |
| `openid`, `email`, `profile` | Sign-in identity |
| `User.Read` | User profile |
| `Mail.ReadWrite`, `Mail.Send`, `MailboxFolder.ReadWrite` | Mail through Microsoft Graph |
| `https://outlook.office.com/IMAP.AccessAsUser.All`, `https://outlook.office.com/SMTP.Send` | Mail through Thunderbird's IMAP/SMTP engine |
| `Contacts.ReadWrite` | Read and write Outlook.com contacts |
| `Calendars.ReadWrite` | Read and write Outlook.com calendar |

Notes:
- Graph permissions for a personal Microsoft account (Hotmail/Outlook.com) do not need an admin review. The user consents at first sign-in.
- Org-only permissions or work accounts may need admin consent. Not needed for v0.1.
- Microsoft has no "7-day token expiry in test mode" rule like Google. Test accounts work the same as production accounts.

## 4. Local test checklist

1. Build the fork and start it.
2. Add a Gmail account. Check that the browser opens the Google sign-in page.
3. After sign-in, check that a refresh token is saved in the Windows credential store.
4. Add a Hotmail account. Check that the Microsoft sign-in page shows our app name.
5. Wait for an access token to expire (about 1 hour) and check that the app renews it without a new sign-in.
6. For Google in Testing status, check the 7-day re-sign-in limit before release.

## 5. References

- Google: <https://developers.google.com/identity/protocols/oauth2/native-app>
- Google scopes and verification: <https://support.google.com/cloud/answer/9110914>
- Google API Services User Data Policy (Limited Use): <https://developers.google.com/terms/api-services-user-data-policy>
- Microsoft identity platform: <https://learn.microsoft.com/en-us/entra/identity-platform/v2-oauth2-auth-code-flow>
- Microsoft Graph permissions: <https://learn.microsoft.com/en-us/graph/permissions-reference>
- Thunderbird OAuth2 code: `comm/mailnews/base/src/OAuth2Providers.sys.mjs`, `comm/mailnews/base/src/OAuth2.sys.mjs`
