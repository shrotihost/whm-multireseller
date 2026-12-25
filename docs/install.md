# Shroti MultiReseller: installing, updating and removing (mr-install)

Shroti MultiReseller is a multi-level reseller plugin for cPanel & WHM. The installer ends by saying where the licence terms are: https://shrotihost.in/legal/multireseller-license by default (site setting `licence_terms_url`; summary in [licence-terms.md](licence-terms.md)).

One root command: `install/mr-install` from an unpacked release, or with `--archive FILE --signature FILE` for a signed release.

| command | what it does |
|---|---|
| `mr-install` | install, or update when already installed; the same command resumes a run that was cut off |
| `mr-install --check` | server check and status; changes nothing |
| `mr-install --config FILE` | also install FILE as the site config, checked by the plugin's own rules first |
| `mr-install --uninstall` | back to the state saved before the first install; the data folder is kept |
| `mr-install --uninstall --remove-data` | the same, then the data folder too (store, activity log, settings, licence); only when root asks |
| `mr-install --download` | reserved: no download address is set yet (placeholder) |

## Steps
Each step records how to undo it in `/var/cpanel/shroti_mr/install/journal.json`.
1. **Server check**, which changes nothing and refuses politely:
   - operating system and cPanel version against the declared list;
   - Python 3.9 or newer at `/usr/bin/python3`;
   - cPanel's tools and its API token store;
   - 200 MB free;
   - the config file, if one is given.
2. **save:** copy everything the installer will change, and record the hook and AppConfig state. The state before the first install is kept in `saved-initial`; the state before each run is kept in `saved-run`.
3. **code:** copy to `/usr/local/shroti_mr` (core parts only: `shroti_mr`, `bin`, `whm`, `install`).
4. **data:**
   - create the store (0700/0600) and run the database migrations, core and lane extensions;
   - on a fresh store, write `enforce.off`, so nothing is enforced until root's wizard switches the plugin on.
5. **config:** the site config, if given.
6. **extension:** the package extension.
7. **page:** the CGI, the menu icon, and AppConfig with `icon=shroti_mr.svg`.
8. **hooks:** the hook module, with as many entries as `Hook.pm` lists.
9. **cron.**
10. **selftest:**
    - `mr-hook`'s self-test;
    - the page is registered;
    - all hook entries are present.

When a step fails, every earlier step of the run is undone and the managed places go back to `saved-run`; the exit code is 1. A run that was killed resumes from where it stopped. Only one run at a time (a lock). Every command is an argument list with a clean environment.

## Declared support
| system | status |
|---|---|
| CloudLinux 9 with cPanel 11.138 | tested (a CloudLinux 9 test server) |
| AlmaLinux 8, 9; Rocky Linux 8, 9; CloudLinux 8 | declared, **not tested** |
| Ubuntu 22.04, 24.04 | declared, **not tested** |
| cPanel 11.130 to 11.136 | declared, **not tested**; the format of the token store must be checked on each |

The plugin needs Python 3.9's standard library only. On AlmaLinux 8, `/usr/bin/python3` is 3.6 unless a newer version is installed, so the check refuses there until Python 3.9 or newer is present. That case is declared but untested.

## Signatures
- Release archives are checked with RSA PKCS#1 v1.5 over SHA-256, using the standard library.
- The release key (`SIGNING_KEY`) and the download address (`DOWNLOAD_URL`) are placeholders, so today an archive installs only with `--key FILE`, which is meant for tests.
- Archive members must be plain files or folders under `mr/`. Anything else is refused.

## What uninstall leaves
- **Kept:** the data folder `/var/cpanel/shroti_mr` (store, audit, journal), unless root adds `--remove-data`. Deletion is never automatic.
- **Without a saved state** (the plugin was put in place by other means than `mr-install`): the uninstall unregisters the hooks and the WHM page and removes the plugin's own fixed places: the code, the CGI folder, the menu icon, the package extension, the hook library and the cron file. It names what it removed. Nothing else is touched.
- **Not removed:** the WHM customisation entries the plugin wrote for resellers. They belong to each reseller and stay valid.

---
cPanel, WebHost Manager and WHM are registered trademarks of WebPros International LLC. Shroti MultiReseller is not made or endorsed by WebPros.
