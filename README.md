# Pilotis — Keycloak UI theme

Custom Keycloak theme for **Pilotis** (login, account and email screens). The
login theme reproduces the `pilotis-authentification.html` reference mock-up —
a white form column next to a navy brand column with a carousel of Pilotis
screens — and covers every authentication state of the mock-up, wired to
Keycloak's real flows.

> Historical note: this theme started life under other names (`esigmap`,
> `WENZE`, a Sénégal public-procurement portal). The `login/` theme has been
> rebuilt for Pilotis; see [Known limitations](#known-limitations--follow-ups)
> for what's still pending in `account/`.

## Repository layout

```
.
├── META-INF/keycloak-themes.json   # Declares the "pilotis" theme (login, account, email)
├── login/                          # Login theme (covered below)
├── account/                        # Account console theme (legacy, needs a follow-up pass)
├── email/                          # Transactional email templates (FreeMarker + text)
└── .gitlab-ci.yml                  # rsync + docker cp deploy to the qualification VPS
```

```
login/
├── theme.properties          # parent=base, pilotis.css + pilotis.js, Pilotis settings
├── template.ftl              # shared layout (AuthShell + AuthShowcase of the mock-up)
├── components/pilotis.ftl    # FreeMarker component kit (heading, fields, OTP, state cards, icons…)
├── *.ftl                     # one file per Keycloak screen
├── messages/                 # messages_fr / _en
└── resources/
    ├── css/pilotis.css       # styles of the mock-up, as plain CSS
    ├── js/pilotis.js         # behaviours of the mock-up
    ├── fonts/                # Geist, Saira (extracted from the mock-up)
    └── images/               # pilotis-asset-management.svg (logo), showcase/*.webp, favicons
```

## The login theme, screen by screen

The source of truth is the interactive mock-up `pilotis-authentification.html`
(a Next.js + Tailwind v4 export). Every screen and state it contains is mapped
onto the Keycloak template that actually serves it:

| Mock-up route | Keycloak template | How the state is reached |
|---|---|---|
| `connexion` | `login.ftl` | Login form: client-side validation, server error under the password field, email kept on error. |
| `connexion?etat=desactive` | `login.ftl` / `error.ftl` | `accountDisabledMessage` (Keycloak 26 renders it through `error.ftl`). |
| `erreur?etat=verrouille` | `login.ftl` / `error.ftl` | Brute-force protection (`accountTemporarilyDisabledMessage`…). |
| `connexion?etat=reinitialise` | `login.ftl` | Success banner when Keycloak returns `accountPasswordUpdatedMessage`. |
| `verification` | `login-otp.ftl` | TOTP second factor (several OTP devices supported). |
| `cle-de-securite` | `webauthn-authenticate.ftl` (new) | "Utiliser une clé de sécurité" on the OTP screen posts the real WebAuthn execution. Only shown when the user owns a key. |
| `cle-de-securite?etat=echec` | `webauthn-error.ftl` (new) | WebAuthn failure; "Réessayer avec ma clé" retries the same execution. |
| `configuration-totp` | `login-config-totp.ftl` | Real QR code and secret from Keycloak, copy button with toast. |
| `invitation` | `info.ftl` → `login-update-password.ftl` | Admin "execute actions" email (`UPDATE_PASSWORD`, `CONFIGURE_TOTP`). The confirmation page remembers the invitation flow (sessionStorage) so the password step shows the "Activez votre accès" variant. |
| `invitation?etat=expire` / `utilise` / `revoque` | `error.ftl` | Keycloak returns the same message for an expired and a reused link; `pilotis.js` reads the action token in the URL (`typ`, `exp`) to pick the right card. "Revoked" = the pending user was disabled or deleted. |
| `information?type=lien-demande` | `error.ftl` | Only when `invitationRenewalUrl` is configured (see below). |
| `mot-de-passe-oublie` | `login-reset-password.ftl` | |
| `information?type=email-envoye` | `login.ftl` / `info.ftl` | Keycloak returns to the login page with `emailSentMessage`. |
| `nouveau-mot-de-passe` | `login-update-password.ftl` | Reset variant (default). Password hint rules + confirmation checked client-side; other sessions are logged out. |
| `nouveau-mot-de-passe?etat=expire` | `error.ftl` | Expired or already used reset link. |
| `information?type=mot-de-passe-mis-a-jour` | `info.ftl` | `accountPasswordUpdatedMessage` / `accountUpdatedMessage`. |
| `deconnexion` | `logout-confirm.ftl` (new) | Keycloak logout confirmation. |
| `deconnexion?etat=termine` | `info.ftl` | `successLogout`. |
| `page-expiree` | `login-page-expired.ftl` | |
| `erreur` | `error.ftl` | Generic error; Keycloak's own message is shown as a detail line. |
| `/sgp` ("Connexion réussie") | — | The Pilotis application itself: Keycloak redirects there after login. |

Screens Keycloak needs but the mock-up doesn't show (`select-authenticator`,
`login-update-profile`, `login-verify-email`, `register`, `terms`,
`login-oauth-grant`, `login-idp-link-confirm`, `bypass_kerberos`) reuse the same
components. Any other parent-theme page (e.g. `webauthn-register`) is rendered
inside the same layout with a generic styling fallback (`.pl-generic`).

### Design system

- Palette: the "espace SGP" theme of Pilotis Asset Management (mock-up V2):
  primary `#1b45c4` (hover `#163aa1`), text `#0f172a` / `#465062`, field
  borders `#7c8698`, 2 px focus outline. The "Pilotis Capital" variant of the
  V2 mock-up is intentionally not included.
- `template.ftl` — Pilotis Asset Management layout (mock-up V2): form column
  with the Asset Management logo, navy `#122d60` brand column ("Plateforme en
  ligne de conformité réglementaire.") with the animated 4-screen carousel and
  captions on ≥ 1024 px, navy banner on smaller screens. It keeps Keycloak 26's
  session scripts (import map, `authChecker.js`).
- `components/pilotis.ftl` — macros mirroring the mock-up components:
  `heading`, `backLink`, `stateCard`, `note`, `field`, `password`, `otp`,
  `submit`, `alert`, `notice`, `icon` (lucide paths copied verbatim).
- `resources/css/pilotis.css` — the mock-up's Tailwind values as plain CSS
  (oklch colors converted to exact hex). No build step is needed.
- `resources/js/pilotis.js` — password visibility, OTP input, form validation
  and double-submit protection, carousel, toasts, clipboard, WebAuthn ceremony,
  variant selection for action links.
- Fonts, logo and carousel screenshots were extracted from the mock-up and are
  self-hosted: the login pages make no third-party requests.

The legacy bundles (`esigmap.css/js`, Flowbite `script.js`, jQuery, Alpine,
`password-toggle.js`, `reset-flow.*`) are no longer loaded by the login theme.

### Theme settings (`login/theme.properties`)

| Key | Purpose |
|---|---|
| `appUrl` | Pilotis application URL, used when Keycloak has no client to return to ("Se reconnecter", "Rester connecté", "Aller à la connexion"). |
| `invitationRenewalUrl` | Backend endpoint behind "Demander un nouveau lien". **It doesn't exist yet**: while the key is empty, the button is hidden. Expected contract: `POST {"token": "<expired action token>"}` → 2xx, then notify the realm admin. |

### Realm configuration expected by the design

- **Required actions order**: in *Authentication → Required actions*, put
  *Update Password* above *Configure OTP*, so an invited user sets a password
  before the second factor. Keycloak's default order is the opposite.
- **Invitations**: send *execute actions* emails with `UPDATE_PASSWORD` and
  `CONFIGURE_TOTP` and a 72 h lifespan (the copy says links last 72 hours).
- **Security key**: in the browser flow, set *WebAuthn Authenticator* to
  `ALTERNATIVE` next to *OTP Form* in the conditional 2FA sub-flow.
- **Lockout**: enable brute-force detection for the "Accès temporairement bloqué" screen.

### Internationalization

Every text of the login theme comes from `login/messages/messages_{fr,en}.properties`
(keys prefixed `pl`), so the page follows the language Keycloak picks (browser
language, `ui_locales`, or the language switcher) together with Keycloak's own
messages. French is the reference copy from the mock-up; English is a translation.
The themes only offer French and English (`locales=fr,en` in each
`theme.properties`). Texts needed by `pilotis.js` (validation, toasts, accessibility
labels) are rendered into a hidden `#pl-i18n` element by `template.ftl`.

Keycloak formats messages with Java `MessageFormat`: write an apostrophe as `''`
in the properties files, and use `{0}`, `{1}`… for parameters.

The HTML emails (`email/html`) work the same way: their texts are in
`email/messages/messages_{fr,en}.properties` (keys prefixed `pl`) and follow the
recipient's language, including dates.

## The email theme

Transactional emails (`email/html/*.ftl`) use the login theme's palette: navy
`#122d60` for the brand stripe and footer, `#1b45c4` for action buttons,
`#0f172a` / `#465062` for text, `#e2e8f0` borders, and the same success,
warning and critical colors. The header shows the Pilotis Asset Management logo and the email category;
the product name is "Pilotis SGP" everywhere.

Settings in `email/theme.properties`:

| Key | Purpose |
|---|---|
| `logoUrl` | Stable public URL of the logo PNG. By default the logo is served by Keycloak at a versioned URL, which changes on each Keycloak upgrade (older emails would lose their logo). |
| `privacyUrl` | Privacy policy link in the footer (hidden when empty). |
| `fontsCssUrl` | Stylesheet loading Geist and Saira, served with CORS (e.g. Google Fonts). Keycloak serves theme resources without CORS, so fonts can't be self-hosted for email. When empty, emails use Arial; Gmail and Outlook use Arial in any case. |

## Local preview

Mount this repo into a throwaway Keycloak container.

**PowerShell (recommended on Windows):**

```powershell
docker run --rm -p 8080:8080 `
  -e KC_BOOTSTRAP_ADMIN_USERNAME=admin -e KC_BOOTSTRAP_ADMIN_PASSWORD=admin `
  -v "${PWD}:/opt/keycloak/themes/pilotis-am" `
  quay.io/keycloak/keycloak:26.6.2 start-dev --spi-theme--cache-themes=false --spi-theme--cache-templates=false
```

**Git Bash on Windows:** prefix the command with `MSYS_NO_PATHCONV=1`,
otherwise the container path `/opt/keycloak/themes/pilotis-am` is rewritten and
Keycloak silently falls back to its default theme.

Then in the admin console (`http://localhost:8080`): **Realm settings → Themes**,
set the Login, Email and Account themes to `pilotis-am`. To see every state:
- **Disabled / locked account**: disable a test user, or enable brute-force
  detection and fail the password a few times.
- **OTP / security key**: add *Configure OTP* (and *WebAuthn Register*) as
  required actions for a test user; enable WebAuthn as described above.
- **Forgot password / invitation**: configure SMTP to a dev mail catcher
  (e.g. MailHog) and use "Mot de passe oublié" or *Credentials → Send email*.
- **Expired / used / revoked invitation**: send a link with a 1 s lifespan,
  open a link twice, or disable the user before opening it.

## Deployment

The theme is named **`pilotis-am`**: for a folder deployment, Keycloak uses the
folder name under `/opt/keycloak/themes/` as the theme name
(`META-INF/keycloak-themes.json` only matters for a JAR deployment).

`.gitlab-ci.yml` deploys on every push to `main`:

1. `rsync --delete` of the theme folders (not `.git` nor the README) to
   `$THEME_PATH` on the qualification VPS;
2. the container's `/opt/keycloak/themes/pilotis-am` is deleted, then replaced
   with that copy, so no stale file survives;
3. leftovers of the previous pipeline are removed (it copied the repository
   content straight into `themes/`, creating invalid `login/`, `email/`,
   `account/`… folders, so the realm kept serving an old manual copy);
4. `keycloak_qualification` is restarted to flush Keycloak's theme cache
   (about one minute of downtime), and the job waits until it has started.

**One-time setup after the first deployment**: in the admin console, *Realm
settings → Themes*, select `pilotis-am` for Login, Email and Account. The old
`pilotis` folder, if present in the container, is left untouched and can be
removed once `pilotis-am` is validated.

The copy lives in the container's filesystem: if the container is recreated
from its image (not just restarted), re-run the pipeline, or mount
`$THEME_PATH` as a volume on `/opt/keycloak/themes/pilotis-am`.

## Known limitations / follow-ups

- **`account/` theme**: still uses the old `esigmap.css`/`esigmap.js` bundle
  and hasn't been re-skinned.
- **Unused legacy assets**: `resources/js/{script,esigmap,password-toggle,reset-flow,jquery.min,alpine.min}.js`,
  `resources/css/{esigmap,boxicons.min,reset-flow}.css`, `images/reporting/logo-pilotis.svg`
  and `components/atoms|molecules` are no longer referenced by the login theme.
  They can be deleted once nothing else depends on them.
- **Invitation role badge**: the mock-up shows the invited user's role
  ("Manager · Conformité"). Keycloak doesn't expose it to the password
  template; it needs a custom user attribute or SPI.
- **Invitation renewal endpoint**: see `invitationRenewalUrl` above.
