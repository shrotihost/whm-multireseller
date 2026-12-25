# Shroti MultiReseller: guide for resellers (Super Alpha, Alpha, Master, WHM Reseller)

You find the plugin in WHM under Plugins. It shows only your own branch: you, and the accounts and resellers below you.

## What you can sell
- You sell the levels below your own. A Master, for example, sells WHM Resellers and cPanel accounts.
- Each sale uses one of your packages. The package decides the new account's level and limits. A form or a billing
  system cannot raise them.
- Your own package sets your limits:
  - how many accounts of each level your whole branch may have;
  - your disk pool and bandwidth pool.
- **Create reseller** shows the room left at each level above the new account before you confirm.
- A create that would pass a limit is refused before the account exists, whichever way it is made: the plugin's
  pages, WHM's own Create Account form, the API or WHMCS.

## Your packages
- Packages you make in WHM (Add a Package) are for cPanel accounts.
- To sell a reseller level with your own package, ask the server owner to give that package a level.

## Day to day
- **Dashboard:** use against your limits, what needs attention (a reseller at its limit, a suspended account), and
  recent activity.
- **Resellers** and **Accounts:** a row's menu has the following:
  - **Log in:** a one-time WHM or cPanel session.
  - **Suspend** and **unsuspend.** Suspending a reseller suspends its whole branch, its clients included.
    Unsuspend brings back what that suspend stopped; an account suspended for another reason stays suspended.
  - **Change package:** within your limits.
  - **Move:** to another reseller in your branch.
  - **Delete:** you type the name to confirm. A reseller with accounts below it cannot be deleted. Nothing is deleted
    by itself.
- **Activity:** every change in your branch.
- **Transfers:** bring accounts in from another server (when the server's edition includes it).
- **Branding:** your brand, shown to your clients in cPanel (when the server's edition includes it).

## Load
Each account's page shows its last hour: CPU and memory (on servers with CloudLinux) and the mail it sent. Your own page shows your whole branch. If your host has set a notice level, you get an e-mail when your branch passes it. That is a notice only: nothing is stopped.

## Your own WHMCS
- Create a WHM API token with an expiry. Ask the server owner to register it for the plugin with only the scopes you
  need.
- Add the server in WHMCS with the Shroti MultiReseller module ([whmcs-setup.md](whmcs-setup.md)).
- The module can create, suspend, unsuspend, upgrade, terminate, renew, change passwords, show usage and log in.
  Optional configurable options give a reseller you sell **extra accounts** or **extra disk** above its package. That
  works only within your own limits, and setting an option back to 0 takes the extra away.
- Never use a password in WHMCS, only the token.

## What you cannot do (by design)
- You cannot see or change anything outside your branch.
- You cannot act on yourself or on the accounts above you.
- You cannot give a level equal to or above your own.
- You cannot set CloudLinux limits yourself in a package or request. If the server sells CloudLinux, it is set
  through the plugin up to your paid level.
- You cannot see or change the server's update, licence or repair settings.

---
cPanel, WebHost Manager and WHM are registered trademarks of WebPros International LLC. Shroti MultiReseller is not made or endorsed by WebPros.
