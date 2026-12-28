#!/bin/sh
set -eu

if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <prockeep|iconkeep|keywash> <version> <sha256>" >&2
  exit 1
fi

CASK="$1"
VERSION="$2"
SHA256="$3"
FILE="Casks/${CASK}.rb"

if [ ! -f "$FILE" ]; then
  echo "Cask file not found: $FILE" >&2
  exit 1
fi

case "$SHA256" in
  *[!0-9a-fA-F]*|"")
    echo "Invalid sha256 value: $SHA256" >&2
    exit 1
    ;;
esac

if [ "${#SHA256}" -ne 64 ]; then
  echo "sha256 must be 64 hex characters" >&2
  exit 1
fi

TMP="$(mktemp)"
awk -v ver="$VERSION" -v sha="$SHA256" '
  /^  version "/ { print "  version \"" ver "\""; next }
  /^  sha256 "/ { print "  sha256 \"" sha "\""; next }
  { print }
' "$FILE" > "$TMP"
mv "$TMP" "$FILE"
echo "Updated $FILE to version $VERSION ($SHA256)"
