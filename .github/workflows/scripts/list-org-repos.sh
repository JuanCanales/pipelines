#!/usr/bin/env bash
# Lists the names of all repositories in a GitHub organization.
#
# Usage: ./list-org-repos.sh <org> [output_file]
# Example: GH_TOKEN=xxx ./list-org-repos.sh my-org repos.txt
#
# Requires: gh (GitHub CLI) and jq (both preinstalled on ubuntu-latest)

set -euo pipefail

ORG="${1:?Usage: $0 <org> [output_file]}"
OUT="${2:-repos-${ORG}.txt}"

if [[ -z "${GH_TOKEN:-}" ]]; then
  echo "Error: GH_TOKEN environment variable is not set" >&2
  exit 1
fi

# --paginate fetches every page (100 repos per page).
# type=all includes public, private and internal repos the token can access.
gh api --paginate "orgs/${ORG}/repos?per_page=100&type=all" \
  --jq '.[].name' \
  | sort -f > "$OUT"

echo "Organization: ${ORG}"
echo "Repositories found: $(wc -l < "$OUT")"
echo "Output file: ${OUT}"
