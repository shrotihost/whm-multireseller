# Shroti MultiReseller: guide for the server owner (root)

Shroti MultiReseller is a multi-level reseller plugin for cPanel & WHM. Licence terms: https://shrotihost.in/legal/multireseller-license (summary: [licence-terms.md](licence-terms.md)).

The plugin adds levels above WHM's reseller: Super Alpha > Alpha > Master > WHM Reseller > cPanel account. Each level
sells only the levels below it, inside the limits its own package gives it. Root has no limits.

Installing, updating and removing: [install.md](install.md) and [updates.md](updates.md).

## First steps (WHM > Plugins > the plugin > Tools > Setup)
A fresh install enforces nothing (`enforce.off`): refusals are recorded as "not enforced" and everything goes on.
The setup wizard, which can be resumed, re-run and skipped step by step (12 steps):
1. **Server check.** What the installer found.
2. **Licence or Free:** without a licence the plugin runs as Free (see Editions).
3. **Brand and logo:** until you save a name, logo or colour of your own, every plugin page shows the default
   brand (Shroti Host). Leave the name empty to keep it; your own name replaces it everywhere, its logo included.
   Logos and colours are on the Branding page, which also has "Reset to default".
4. **Existing resellers:** WHM resellers the plugin does not manage yet, and WHMreseller trees
   ([import-whmreseller.md](import-whmreseller.md)).
5. **Level names:** the name of each level on every page, in WHM's package form and in messages.
6. **CloudLinux:** only on a CloudLinux server ([cloudlinux-server.md](cloudlinux-server.md)).
7. **Ready-made packages:** one WHM package per level. Existing packages are never overwritten.
8. **WHMCS connection:** a token and a live test ([whmcs-setup.md](whmcs-setup.md)).
9. **Alerts address.**
10. **Updates:** automatic, notify only or off, and the hour.
11. **Summary**, then 12. **Switch on** (Apply). You can undo the switch.

## Levels come from packages
- Every account's level comes from its WHM package, never from a form or an API request.
- Root's packages carry the level and limits in the plugin's package fields. In WHM > Add a Package or Edit a
  Package, tick **Shroti MultiReseller** under Package Extensions: WHM keeps an extension's fields hidden until it is
  ticked. Choose the level first; only the fields for that level show. A package with a field that does not fit
  its level is not saved, and WHM shows why ("Not saved: ...").
- A reseller's own packages are for cPanel accounts until you give one a level: `mr-admin register-package NAME TIER key=value ...`.
- Limits are checked and held in one locked step, so two creates at the same moment cannot both take the last place:
  - **counts** per level, for the whole branch;
  - the **disk pool** and **bandwidth pool**. Overselling can be on or off per account. With it on, real usage
    (read from what cPanel already measures) still may not pass the pool.

## The tabs
- **Dashboard:** use against limits, what needs attention, and recent activity.
- **Resellers** and **Accounts:** the tree. A row's menu has log in, suspend, change package, move and delete.
  - Delete asks you to type the name.
  - A reseller with accounts below it cannot be deleted.
  - Nothing is ever deleted by itself.
- **Packages:** every package, with the level the plugin gives it.
- **Limits:** root only. Set any account's limits by hand.
- **Transfers:** move accounts from another server into a branch (Pro). The account keeps its passwords. The
  hierarchy is rebuilt last.
- **Activity:** every change, with who, what, the target, the result and the time. It can be exported.
- **Branding:** root's brand. On Pro, each reseller's own brand.
- **Tools:**
  - **Repair** compares the tree with WHM and offers one fix per difference. Each fix is checked again just before it
    runs and is audited. One kind is an **empty WHM account file**: WHM writes an empty file for an owner that does
    not exist. "Remove the empty file" deletes it only while it is still empty and no system user of that name
    exists.
  - **Updates** shows the version, the last check and its result, and has Update now and Go back.
  - **CloudLinux** and **WHMreseller import**.

## Load per branch
- Once an hour the plugin reads:
  - CPU and memory from CloudLinux's own records (`lveinfo`, when CloudLinux is installed);
  - the mail each account sent, failed and deferred, from WHM's mail tracking.
- It scans no home folders. It keeps one row per account in the tree.
- An account's page shows its last hour, and a reseller's page the whole branch. The branch figure is the averages summed, plus the largest single peak.
- A source that cannot be read shows as unknown, never as zero.
- Notices are off by default. Set any of these in the site config; each is a notice only, and nothing is stopped or suspended:
  - `branch_cpu_alert_pct`: average CPU in percent of one core (200 = two cores);
  - `branch_mem_alert_mb`: average memory in MB;
  - `branch_mail_alert_per_hour`: messages sent in an hour.
- The weekly summary has the last hour too.

## Selling through WHMCS
One module serves root and every level ([whmcs-setup.md](whmcs-setup.md)).
- Each level's WHMCS uses that reseller's own limited WHM API token. It can sell only lower levels.
- Optional configurable options:
  - CloudLinux level;
  - seats;
  - **extra accounts** and **extra disk** (`account.limits`).
- The extras are absolute values. They stay through package changes, and the parent's own limits still apply.

## Editions
- **Free:** Master level only, up to 5 resellers, credit line shown.
- **Standard:** all levels, no reseller limit, CloudLinux.
- **Pro:** adds transfers and each reseller's own branding. The credit line can be removed.

A lapsed licence stops only new use. Existing resellers keep working inside their limits.

## CloudLinux
Before the plugin applies limits for the first time:
1. Run `mr-admin cl-first-preview`. It lists every client whose limits would drop, with a plan id.
2. Confirm with `mr-admin cl-first-confirm ID`.

Until then, CloudLinux sales are stored but not applied on the server.

## If something breaks
- If the plugin or its database fails, websites and root's own work go on. Creates by plugin-managed resellers are
  refused with a clear message.
- A guard runs every 5 minutes. If the hook stops working, it freezes managed resellers at their current account
  counts with WHM's own limit, and gives the limits back when the hook is healthy again.
- Hooks time out after 20 s and never hang WHM.

## Command line (root)
`mr-admin` covers the following; run it with no arguments for the full list:
- `tree`, `show`, `import`, `set-limits` and `register-package`;
- `diff` and `fix`;
- `audit`;
- `api-token-add` and `api-token-remove`;
- `backup-branch`, `restore-plan` and `restore-branch`;
- `whmr-preview` and `whmr-import`.

## Lightweight
- No service of its own runs while idle.

---
cPanel, WebHost Manager and WHM are registered trademarks of WebPros International LLC. Shroti MultiReseller is not made or endorsed by WebPros.
