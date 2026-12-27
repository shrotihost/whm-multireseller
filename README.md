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

## The problems it solves

Hosts and resellers everywhere run into the same walls with plain WHM. These are the ones we built this plugin to remove.

### 1. Resellers can move their own clients, without root

Changing hosts usually means waiting for someone with root access: the new host has to do the move, and the old host often will not help. Resellers get stuck, or lose clients on the way.

| | Usual way | With Shroti MultiReseller |
|---|---|---|
| **Root on the old server** | Usually needed to move a whole reseller | **Not needed** |
| **Root on the new server** | Needed for the move | **Not needed by the reseller.** The host installs the plugin once and allows transfers |
| **What the reseller needs** | A support ticket and a wait | Their old login: a WHM reseller login (Master and above) brings all its clients, a cPanel login brings one account |
| **Who can do it** | The host | The host and every reseller the host allows |

The reseller opens **Transfers** in their own WHM, enters the old login and sees a plan before anything is copied. Then the plugin:

- copies files, databases, email and settings, and checks the copy against the old account;
- warns when a database name has to change, and lists the files that use it;
- counts the clients the old login cannot see, so nobody is left behind without anyone noticing;
- switches DNS where it can, with an undo, and says what to change by hand where it cannot;
- suspends the old account only when a person confirms it and the checks pass. It never deletes anything there.

Transfers are part of the Pro plan. The old server must run cPanel and allow that login to make backups or read its files.

> **Where this stands:** transfers are built and pass our automated tests. Testing against other hosts' servers is still to come before the public release.

### 2. More than one level of resellers

Plain WHM stops at one level. Here a reseller can have resellers of their own: Apex, Super Alpha, Alpha, Master and Reseller, in one tree, with the host always in control.

### 3. Resellers handing out more than they bought

Limits in WHM are set account by account. Here each reseller gets one pool of accounts, disk and bandwidth that covers everyone below them, so they cannot give away more than you allowed.

### 4. One busy client slowing down everyone

On CloudLinux servers you decide how much CPU, memory and I/O each reseller may give a client. The limits are enforced, and higher levels can be sold as an upgrade.

### 5. Billing and server that do not match

Selling several reseller levels from WHMCS normally means manual work. One WHMCS module creates, upgrades, suspends and unsuspends at the right level, including accounts that were suspended directly in WHM. The module comes with every plan; reseller plans can be sold from Standard up.

### 6. Customers seeing someone else's brand

Each reseller can show their own logo and colours to their own customers, and never another reseller's.

## Features

|  |  |
|---|---|
| **Five levels, one tree** | Apex &rarr; Super Alpha &rarr; Alpha &rarr; Master &rarr; Reseller. Each level sells the level below it, and only what you allow. |
| **Pooled limits you control** | Give each reseller a pool of accounts, disk and bandwidth, and decide per resource whether it may be oversold. A reseller can never hand out more than they were given. |
| **Per-level branding** | Every reseller gets their own logo and colours on their own customers' pages. Your customers never see another reseller's brand. |
| **Self-service migration** | Resellers bring their own clients in from another server, with no root login on the old server. Files, email, databases and the DNS switch, with checks and an undo. |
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
| **Standard** | &#8377;399 / month |
| **Pro** | &#8377;999 / month |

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
