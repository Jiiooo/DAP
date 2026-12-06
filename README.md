# DAP: Dompet Amal Polibatam

Front-end access pages (log in, sign up, help) for the **Sistem Informasi Dompet Amal Polibatam**, a charity-wallet information system concept for Politeknik Negeri Batam. The interface text is in Indonesian.

> **Demo only.** There is no backend. Forms validate on the client and show a notice; nothing is sent or stored.

## Pages

| Page | Purpose |
|------|---------|
| `login.html` | Log in with email and password (plus Google/Facebook buttons, demo only) |
| `signup.html` | Create an account, with password confirmation |
| `bantuan.html` | Help: account recovery form and FAQ |

## Features

- Responsive split layout, checked at 375px and 1440px
- Semantic HTML5: labelled fields, correct `type`/`autocomplete`, alt text, skip link
- Client-side validation with inline, screen-reader-announced errors
- Visible keyboard focus, AA-contrast palette derived from the campus teal
- Reduced-motion friendly; background image compressed (449 KB to 79 KB)

## Tech

Plain HTML, CSS and a small vanilla JavaScript file (`script.js`). No framework, no build step, no external requests.

## Screenshots

| Desktop (1440px) | Mobile (375px) |
|---|---|
| ![Login desktop](docs/screenshots/login-desktop.png) | ![Login mobile](docs/screenshots/login-mobile.png) |
| ![Sign up desktop](docs/screenshots/signup-desktop.png) | ![Sign up mobile](docs/screenshots/signup-mobile.png) |
| ![Help desktop](docs/screenshots/bantuan-desktop.png) | ![Help mobile](docs/screenshots/bantuan-mobile.png) |

## Run locally

Open `login.html` in a browser, or serve the folder:

```bash
python3 -m http.server 8000
```

Then visit <http://localhost:8000/login.html>.

## License

[MIT](LICENSE). The Politeknik Negeri Batam logo and campus photo belong to their respective owners.
