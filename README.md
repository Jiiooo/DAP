<a id="top"></a>

<div align="center">

<img src="asset/logo_poltek.jpg" alt="Politeknik Negeri Batam logo" width="90">

# DAP: Dompet Amal Polibatam

**Responsive log in, sign up and help pages for a campus charity-wallet information system.**

![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/Vanilla_JS-F7DF1E?logo=javascript&logoColor=black)
![No build step](https://img.shields.io/badge/build-none-brightgreen)
![Demo only](https://img.shields.io/badge/mode-demo%20only-orange)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/Jiiooo/DAP?logo=github)](https://github.com/Jiiooo/DAP/commits/main)

[**🎬 Demo GIF**](#-demo) &nbsp;·&nbsp;
[**🖼️ Screenshots**](#-screenshots) &nbsp;·&nbsp;
[**🚀 Getting started**](#-getting-started) &nbsp;·&nbsp;
[**🐞 Report a bug**](https://github.com/Jiiooo/DAP/issues/new)

<br>

<img src="docs/demo.gif" alt="Demo: validation errors on the log in form, sign up with mismatched passwords, then the help FAQ" width="720">

<sub>Log in validation → sign up with password mismatch → help page FAQ (recorded from the real pages).</sub>

</div>

## 📑 Table of contents

- [About](#-about)
- [Demo](#-demo)
- [Screenshots](#-screenshots)
- [Features](#-features)
- [How it works](#-how-it-works)
- [Tech stack](#-tech-stack)
- [Getting started](#-getting-started)
- [Project structure](#-project-structure)
- [Roadmap and known limitations](#-roadmap-and-known-limitations)
- [FAQ and troubleshooting](#-faq-and-troubleshooting)
- [Credits](#-credits)
- [License](#-license)

## ✨ About

Front-end access pages for the **Sistem Informasi Dompet Amal Polibatam**, a charity-wallet information system concept for Politeknik Negeri Batam. The interface text is in Indonesian; this README is in English.

> [!WARNING]
> **Demo only.** There is no backend. Forms validate on the client and show a notice; nothing is sent or stored. The Google and Facebook buttons only show a "not available" message.

There is no hosted version of this repo yet. Watch the GIF below or [run it locally](#-getting-started) in a few seconds.

## 🎬 Demo

<div align="center">
<img src="docs/demo.gif" alt="Animated demo of the log in, sign up and help pages" width="720">
</div>

<p align="right"><a href="#top">↑ back to top</a></p>

## 🖼️ Screenshots

| Page | Desktop (1440 px) | Mobile (375 px) |
|---|:---:|:---:|
| **Log in** | ![Login desktop](docs/screenshots/login-desktop.png) | <img src="docs/screenshots/login-mobile.png" alt="Login on mobile" width="180"> |
| **Sign up** | ![Sign up desktop](docs/screenshots/signup-desktop.png) | <img src="docs/screenshots/signup-mobile.png" alt="Sign up on mobile" width="180"> |
| **Help** | ![Help desktop](docs/screenshots/bantuan-desktop.png) | <img src="docs/screenshots/bantuan-mobile.png" alt="Help on mobile" width="180"> |

<p align="right"><a href="#top">↑ back to top</a></p>

## 🧭 Features

| | Feature |
|:---:|---|
| 📱 | Responsive split layout, checked at 375 px and 1440 px |
| ✅ | Client-side validation with inline errors |
| ♿ | Semantic, accessible markup |
| 🎨 | Teal palette derived from the campus colors, AA contrast |
| 🪶 | No framework, no build step, no external requests |

<details>
<summary><b>📄 Pages</b></summary>

| Page | Purpose |
|------|---------|
| `login.html` | Log in with email and password (plus Google/Facebook buttons, demo only) |
| `signup.html` | Create an account, with password confirmation |
| `bantuan.html` | Help: account recovery form and FAQ |

</details>

<details>
<summary><b>✅ Validation rules</b></summary>

Implemented in `script.js`:

- Email is required and must match a basic `name@domain.tld` pattern.
- Password is required on log in. On sign up it must also be at least 8 characters, and the confirmation must match.
- On error, the field gets `aria-invalid`, a message appears below it, and focus moves to the first invalid field.
- On success, a status message explains that this is a demo and nothing was sent.

</details>

<details>
<summary><b>♿ Accessibility and performance</b></summary>

- Labelled fields, correct `type` and `autocomplete` attributes, alt text, and a skip-to-content link.
- Errors are announced to screen readers (`role="status"` for notices, errors tied via `aria-describedby`).
- Visible keyboard focus and an AA-contrast palette.
- Reduced-motion friendly; the background image was compressed from 449 KB to 79 KB.

</details>

<p align="right"><a href="#top">↑ back to top</a></p>

## 🔀 How it works

### Page flow

```mermaid
flowchart TD
    L[login.html] -->|Sign up link| S[signup.html]
    S -->|Log in link| L
    L -->|Forgot username or password| B[bantuan.html]
    L -->|Bantuan link| B
    S -->|Bantuan link| B
    B -->|Back to Log in| L
```

### Form handling

```mermaid
flowchart TD
    A([User submits form]) --> V{"script.js validates<br/>email, password, confirmation"}
    V -->|invalid| E["Show inline error,<br/>set aria-invalid, focus first bad field"]
    V -->|valid| N["Show demo notice:<br/>nothing is sent or stored"]
    G([Click Google / Facebook]) --> U["Show 'not available in this demo'"]
```

<p align="right"><a href="#top">↑ back to top</a></p>

## 🧰 Tech stack

| Area | Technology |
|---|---|
| Markup | ![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white) |
| Styling | ![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white) (custom properties, no framework) |
| Behavior | ![JavaScript](https://img.shields.io/badge/Vanilla_JS-F7DF1E?logo=javascript&logoColor=black) (`script.js`, no dependencies) |
| Tooling | None. No build step, no package manager |

## 🚀 Getting started

**Prerequisites:** a modern browser. Python 3 is optional, only to serve the folder. No environment variables or configuration are needed.

<details open>
<summary><b>🌐 Just open the file</b></summary>

```bash
git clone https://github.com/Jiiooo/DAP.git
cd DAP
xdg-open login.html      # Linux
# open login.html        # macOS
# start login.html       # Windows (cmd)
```

</details>

<details>
<summary><b>🐍 Serve with Python</b></summary>

```bash
python3 -m http.server 8000
```

Then visit <http://localhost:8000/login.html>.

</details>

<p align="right"><a href="#top">↑ back to top</a></p>

## 🗂️ Project structure

<details>
<summary>Show the file tree</summary>

```text
login.html        # Log in page
signup.html       # Sign up page
bantuan.html      # Help: account recovery + FAQ
style.css         # All styles (CSS custom properties, responsive)
script.js         # Client-side validation and demo notices
asset/            # Campus logo, background photo, Google/Facebook icons
docs/
├── demo.gif      # Animated demo used in this README
└── screenshots/  # Desktop and mobile screenshots
```

</details>

## 🗓️ Roadmap and known limitations

- [x] Log in, sign up and help pages
- [x] Responsive layout (375 px to 1440 px)
- [x] Client-side validation with accessible errors
- [x] Compressed background image, no external requests
- [ ] A backend or API for real authentication and account recovery
- [ ] Working Google and Facebook sign-in (the buttons are placeholders)
- [ ] Donation and wallet pages (only the access pages exist)
- [ ] A hosted demo (for example GitHub Pages)

<p align="right"><a href="#top">↑ back to top</a></p>

## ❓ FAQ and troubleshooting

<details>
<summary>I clicked "Sign up" and no account was created.</summary>

Expected. This is a front-end demo with no server, so nothing is sent or stored.

</details>

<details>
<summary>The Google or Facebook button just shows a message.</summary>

Those buttons are placeholders and report that the feature is not available in this demo.

</details>

<details>
<summary>Images or styles are missing when I open the HTML file.</summary>

Keep the folder structure intact: the pages load `style.css`, `script.js` and the `asset/` folder by relative path.

</details>

<details>
<summary><code>python3 -m http.server</code> says the port is in use.</summary>

Pick another port, for example `python3 -m http.server 8080`, and visit that port instead.

</details>

## 🙌 Credits

- Built by [Jiiooo](https://github.com/Jiiooo).
- The Politeknik Negeri Batam logo and campus photo belong to their respective owners.
- Google and Facebook logos belong to their respective owners and are used only as button icons.

## 📄 License

[MIT](LICENSE) © Jiiooo. The Politeknik Negeri Batam logo and campus photo are not covered by this license.

<p align="right"><a href="#top">↑ back to top</a></p>
