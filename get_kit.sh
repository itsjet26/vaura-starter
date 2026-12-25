#!/bin/bash
# Downloads the VAURA editor kit into kit/ next to this file: the newest, or the version given (bash get_kit.sh <version>).
# Safe to run again: your kit/ads/, the brands' packs and what this chat knows (kit/.vaura*) stay. No download: the kit you have stays.
set -o pipefail
cd "$(dirname "$0")" || exit 1
[ -n "$KIT_URL" ] && [ -n "$VAURA_MCP_KEY" ] || { echo "KIT_URL or VAURA_MCP_KEY is not set: this isn't the VAURA cloud environment."; exit 1; }
new=$(mktemp -d) || exit 1
trap 'rm -rf "$new"' EXIT
if ! curl -fsS --max-time 60 -H "Authorization: Bearer $VAURA_MCP_KEY" "${KIT_URL%/}/bundle${1:+?v=$1}" | tar xz -C "$new" || [ ! -s "$new/kit/VERSION" ] || [ ! -s "$new/kit/CLAUDE.md" ]; then
  echo "The kit didn't download.$([ -f kit/VERSION ] && echo " Kit $(cat kit/VERSION) is still here.")"; exit 1
fi
mkdir -p kit
# The old kit's own files go, so none of them lingers beside the new ones.
find kit -mindepth 1 -maxdepth 1 ! -name ads ! -name brands ! -name '.vaura*' -exec rm -rf {} +
cp -R "$new/kit/." kit/ && echo "kit $(cat kit/VERSION)"
