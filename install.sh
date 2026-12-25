#!/bin/sh
# Shroti MultiReseller installer.
# A multi-level reseller plugin for cPanel & WHM.
#   curl -fsSL https://get.shrotihost.in/multireseller | sudo bash
# Website and license terms: https://shrotihost.in/legal/multireseller-license
#
# This script downloads the latest signed release from GitHub, checks it, and
# runs the plugin's own root installer (install/mr-install). It changes nothing
# until the plugin is downloaded and checked, and the plugin stays switched off
# until you run its setup wizard. It never asks for a password or a key.
set -eu

REPO="shrotihost/whm-multireseller"
NAME="Shroti MultiReseller"
SITE="https://shrotihost.in"
TARBALL="shroti-multireseller.tar.gz"

say()  { printf '%s\n' "$*"; }
err()  { printf '\033[31m%s\033[0m\n' "$*" >&2; }
die()  { err "$*"; exit 1; }

# Brand banner (pure ASCII; brand purple when the terminal supports colour,
# and plain when piped to a file or when NO_COLOR is set).
banner() {
  _p=""; _b=""; _d=""; _r=""
  if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
    _p=$(printf '\033[38;2;168;16;199m'); _b=$(printf '\033[38;2;63;167;255m')
    _d=$(printf '\033[2m');              _r=$(printf '\033[0m')
  fi
  printf '\n'
  printf '%s%s%s\n' "$_p" ' ####  #   #  ####    ###   #####  #####' "$_r"
  printf '%s%s%s\n' "$_p" '#      #   #  #   #  #   #    #      #  ' "$_r"
  printf '%s%s%s\n' "$_p" ' ###   #####  ####   #   #    #      #  ' "$_r"
  printf '%s%s%s\n' "$_p" '    #  #   #  #  #   #   #    #      #  ' "$_r"
  printf '%s%s%s\n' "$_p" '####   #   #  #   #   ###     #    #####' "$_r"
  printf '\n'
  printf '  %sMultiReseller%s  %smulti-level reseller hosting for cPanel & WHM%s\n\n' \
    "$_b" "$_r" "$_d" "$_r"
}

banner

# 1. Must be root on a cPanel & WHM server.
[ "$(id -u)" = 0 ] || die "Please run as root:  curl -fsSL https://get.shrotihost.in/multireseller | sudo bash"
[ -x /usr/local/cpanel/cpanel ] || [ -f /usr/local/cpanel/version ] \
  || die "$NAME needs a cPanel & WHM server. This machine does not look like one."

# 2. Need curl or wget, and tar.
if command -v curl >/dev/null 2>&1; then DL="curl -fsSL"; DLO="curl -fsSL -o"; HEAD="curl -fsSLI -o /dev/null -w %{http_code}"
elif command -v wget >/dev/null 2>&1; then DL="wget -qO-"; DLO="wget -qO"; HEAD="wget -q --spider -S"
else die "Please install curl or wget first."; fi
command -v tar >/dev/null 2>&1 || die "Please install tar first."

REL="https://github.com/$REPO/releases/latest/download"

# 3. Is there a public release yet?
code=$($HEAD "$REL/$TARBALL" 2>/dev/null || true)
case "$code" in
  200|30*) : ;;
  *)
    say ""
    say "$NAME is in early access, and the public release is not out yet."
    say "Nothing has been installed. To join the early access list, visit:"
    say "  $SITE"
    say ""
    exit 0 ;;
esac

# 4. Download the release and its checksum into a fresh temp dir.
TMP=$(mktemp -d /tmp/shroti-mr.XXXXXX) || die "Could not make a temp directory."
trap 'rm -rf "$TMP"' EXIT INT TERM
say "Downloading $NAME ..."
$DLO "$TMP/$TARBALL" "$REL/$TARBALL" || die "Download failed."
$DLO "$TMP/$TARBALL.sha256" "$REL/$TARBALL.sha256" || die "Could not fetch the checksum."

# 5. Verify the checksum before unpacking anything.
say "Checking the download ..."
want=$(awk '{print $1}' "$TMP/$TARBALL.sha256")
if command -v sha256sum >/dev/null 2>&1; then got=$(sha256sum "$TMP/$TARBALL" | awk '{print $1}')
else got=$(shasum -a 256 "$TMP/$TARBALL" | awk '{print $1}'); fi
[ -n "$want" ] && [ "$want" = "$got" ] || die "Checksum did not match. Nothing was installed."

# 6. Unpack and hand over to the plugin's own installer, which records how to
#    undo every step and refuses politely if the server does not qualify.
tar -xzf "$TMP/$TARBALL" -C "$TMP" || die "Could not unpack the release."
MR=$(find "$TMP" -maxdepth 2 -name mr-install -path '*/install/*' | head -n 1)
[ -n "$MR" ] && [ -x "$MR" ] || die "The release is missing its installer."

say "Running the $NAME installer ..."
"$MR"

say ""
say "Done. Next:"
say "  1. Open \"$NAME\" in WHM."
say "  2. Run the setup wizard."
say "  3. Paste your license key. Your plan decides which features switch on."
say ""
say "License terms: $SITE/legal/multireseller-license"
