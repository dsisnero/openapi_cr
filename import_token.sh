#!/usr/bin/env bash
# Import the access token from the legacy gh_auth JSON cache into openapi's
# OS-keyring-backed GitHub credential store.
set -euo pipefail

cache_file="${1:-${XDG_CONFIG_HOME:-$HOME/.config}/openapi_cr/gh_auth-github.com--dsisnero.json}"

if ! command -v jq >/dev/null 2>&1; then
  echo "Error: jq is required to read the legacy token cache." >&2
  exit 1
fi

if [[ ! -f "$cache_file" ]]; then
  echo "Error: legacy GitHub token cache not found: $cache_file" >&2
  echo "Pass its path as the first argument if it belongs to another account." >&2
  exit 1
fi

umask 077
token_file="$(mktemp -t openapi-github-token.XXXXXX)"
trap 'rm -f "$token_file"' EXIT

jq -er '.access_token | strings | select(length > 0)' "$cache_file" > "$token_file"
./bin/openapi auth import github --file "$token_file"

echo "Imported the current GitHub access token into the OS keyring."
echo "Note: the legacy refresh token remains in $cache_file and is not imported."
