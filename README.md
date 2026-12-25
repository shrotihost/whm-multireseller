<div align="center">

<img src="images/banner.png" alt="Shroti MultiReseller" width="100%">

&nbsp;

![Platform](https://img.shields.io/badge/platform-cPanel%20%26%20WHM-a810c7?style=for-the-badge)
&nbsp;
![Python](https://img.shields.io/badge/python-3.9%2B-3fa7ff?style=for-the-badge)
&nbsp;
![License](https://img.shields.io/badge/license-commercial-111111?style=for-the-badge)
&nbsp;
![Status](https://img.shields.io/badge/status-early%20access-a810c7?style=for-the-badge)

**[Install](#install)** &nbsp;&middot;&nbsp; **[Features](#features)** &nbsp;&middot;&nbsp; **[Screenshots](#screenshots)** &nbsp;&middot;&nbsp; **[Pricing](#pricing)** &nbsp;&middot;&nbsp; **[Docs](docs/)**

</div>

---

> **Early access.** The plugin is built and has passed an independent break test. The one-line install below goes live with the first public release. Want in early? Write to us at [shrotihost.in](https://shrotihost.in).

## Install

One command on your WHM server, as root:

```bash
curl -fsSL https://get.shrotihost.in/multireseller | sudo bash
```

It checks the server, installs the plugin, and leaves everything switched off until you run the setup wizard. Nothing is enforced until you turn it on. Removing it is one command and puts the server back as it was.

If the short link is not reachable on your network, this does the same thing:

```bash
curl -fsSL https://raw.githubusercontent.com/shrotihost/whm-multireseller/main/install.sh | sudo bash
```

Then open **Shroti MultiReseller** in WHM, run the wizard, and paste your license key. Your plan (Free, Standard or Pro) decides which features switch on. It is one plugin for everyone, not separate downloads.

## The problem it solves

Plain WHM gives you one level of resellers. You cannot let a reseller create their own resellers, so a real reseller chain, the kind white-label hosts and agencies actually sell, has to be run by hand or not at all. Limits are per account, not pooled. Branding is all or nothing. Moving a reseller in from another server is a manual slog.

Shroti MultiReseller adds the missing levels and runs them safely, with the host always in control.

## Features

|  |  |
|---|---|
| **Four levels, one tree** | Super Alpha &rarr; Alpha &rarr; Master &rarr; Reseller. Each level sells the level below it, and only what you allow. |
| **Pooled limits you control** | Give each reseller a pool of accounts, disk and bandwidth, and decide per resource whether it may be oversold. A reseller can never hand out more than they were given. |
| **Per-level branding** | Every reseller gets their own logo and colours on their own customers' pages. Your customers never see another reseller's brand. |
| **One-click migration** | Bring a reseller and all their accounts in from another server. Files, email, databases and the DNS switch, with a safe cut-over and rollback. |
| **CloudLinux limits** | Sell CloudLinux resource levels per reseller, enforced, never raised without a paid seat. |
| **A WHMCS module** | One module for the host and every reseller level: orders, upgrades, suspensions and one-click login, all checked against the real tree. |
| **Wizard and CLI** | Install from the shell, configure from a guided wizard in WHM. |
| **Audit log** | Every action that touches an account or a limit is recorded. |
| **Lightweight** | Python standard library only. No PHP service, no database server of its own, no agent sitting in memory. |

## Screenshots

| Host dashboard | Create a reseller | A reseller's own view |
|---|---|---|
| ![Dashboard](images/root-desktop-dashboard.png) | ![Create](images/root-desktop-create.png) | ![Reseller view](images/master-desktop-dashboard.png) |

| Resellers and limits | Per-level branding | Account detail |
|---|---|---|
| ![Resellers](images/root-desktop-resellers.png) | ![Branding](images/master-desktop-branding.png) | ![Detail](images/root-desktop-detail.png) |

## How it works

1. **Install** the plugin and run the wizard.
2. **Create your top-level resellers** (Super Alpha or Alpha) and give each a pool and a tier.
3. **They create their own resellers and customers**, within the pool you set, with their own brand.
4. **Sell it through WHMCS** with the included module, or by hand in WHM.
5. **Migrate** existing resellers in from another server when you are ready.

## Pricing

One plugin, one license key. The key decides which features switch on. These are launch prices.

<div align="center">

| Plan | Launch price |
|:---|:---:|
| **Free** | &#8377;0 |
| **Standard** | &#8377;299 / month |
| **Pro** | &#8377;499 / month |

</div>

The Pro plan removes the small "by Shroti Host" line. One license covers one cPanel server and any number of accounts. The full feature list per tier and current pricing: [shrotihost.in](https://shrotihost.in).

## Requirements

- A cPanel &amp; WHM server, with root.
- Python 3.9 or newer (standard library only).
- Tested on CloudLinux 9 with cPanel 11.138. AlmaLinux, Rocky Linux and Ubuntu are supported in the installer and not yet independently tested.

## License

Shroti MultiReseller is commercial software. Installing or using it means you accept the license terms: [shrotihost.in/legal/multireseller-license](https://shrotihost.in/legal/multireseller-license). This repository holds the installer, the documentation and the images only, not the plugin's source.

## Links

- Website and pricing: [shrotihost.in](https://shrotihost.in)
- Documentation: [docs/](docs/)
- Support: open an issue, or contact us through [shrotihost.in](https://shrotihost.in)

---

<div align="center">

**Built by [Shroti Host](https://shrotihost.in)**

<sub>cPanel, WebHost Manager and WHM are registered trademarks of WebPros International LLC. Shroti MultiReseller is not made or endorsed by WebPros.</sub>

</div>
