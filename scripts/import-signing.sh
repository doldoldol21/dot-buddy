#!/bin/bash
# Puts the release signing certificate in a keychain of its own, for build.sh. The login keychain and trust settings are left alone.
# The signature is the same for every release, so macOS keeps the permissions and the approval a user gave the last version.
#   SIGNING_P12=<base64> SIGNING_P12_PASSWORD=<password> scripts/import-signing.sh <new keychain path>
# Then: SIGN_KEYCHAIN=<that path> ./build.sh
set -euo pipefail
K="${1:?usage: SIGNING_P12=… SIGNING_P12_PASSWORD=… scripts/import-signing.sh <new keychain path>}"
[ -n "${SIGNING_P12:-}" ] && [ -n "${SIGNING_P12_PASSWORD:-}" ] || { echo "SIGNING_P12 and SIGNING_P12_PASSWORD are needed" >&2; exit 2; }
[ -e "$K" ] && { echo "already exists: $K" >&2; exit 2; }
umask 077
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
PW="$(/usr/bin/openssl rand -hex 24)"
printf %s "$SIGNING_P12" | /usr/bin/base64 -D > "$T/i.p12"
security create-keychain -p "$PW" "$K"
security set-keychain-settings "$K"          # no lock timeout
security import "$T/i.p12" -k "$K" -P "$SIGNING_P12_PASSWORD" -T /usr/bin/codesign >/dev/null
security set-key-partition-list -S apple-tool:,apple:,codesign: -s -k "$PW" "$K" >/dev/null
echo "created: $K"
