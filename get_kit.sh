#!/bin/bash
# Downloads the VAURA editor kit into kit/ next to this file: the newest, or the version given (bash get_kit.sh <version>).
# Safe to run again: your kit/ads/ stays.
cd "$(dirname "$0")" || exit 1
[ -n "$KIT_URL" ] && [ -n "$VAURA_MCP_KEY" ] || { echo "KIT_URL or VAURA_MCP_KEY is not set: this isn't the VAURA cloud environment."; exit 1; }
curl -fsS --max-time 60 -H "Authorization: Bearer $VAURA_MCP_KEY" "${KIT_URL%/}/bundle${1:+?v=$1}" | tar xz && echo "kit $(cat kit/VERSION 2>/dev/null)"
