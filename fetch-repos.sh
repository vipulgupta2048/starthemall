#!/bin/bash
# Fetch all repositories associated with the authenticated GitHub user.
# Original Author: Sarav AK (hello@gritfy.com)
# Updated: Uses modern GitHub API auth (Bearer token) and environment variables.

set -euo pipefail

# ── Configuration ────────────────────────────────────────────────────────────
# Set GITHUB_TOKEN via environment variable or .env file.
if [ -f .env ]; then
  # shellcheck disable=SC1091
  export "$(grep -v '^#' .env | xargs)"
fi

if [ -z "${GITHUB_TOKEN:-}" ]; then
  echo "Error: GITHUB_TOKEN is not set." >&2
  echo "Create a .env file with GITHUB_TOKEN=ghp_your_token or export it." >&2
  exit 1
fi

PERPAGE=100 # Maximum allowed by the GitHub API

# Change BASEURL if you want to fetch org repos instead:
#   BASEURL="https://api.github.com/orgs/<your_org_name>/repos"
BASEURL="https://api.github.com/user/repos"

AUTH_HEADER="Authorization: Bearer ${GITHUB_TOKEN}"
ACCEPT_HEADER="Accept: application/vnd.github+json"

# ── Determine total pages via Link header ────────────────────────────────────
LINK_HEADER=$(curl -sI \
  -H "$AUTH_HEADER" \
  -H "$ACCEPT_HEADER" \
  "${BASEURL}?per_page=${PERPAGE}" | grep -i '^link:' || true)

if [ -z "$LINK_HEADER" ]; then
  TOTALPAGES=1
else
  TOTALPAGES=$(echo "$LINK_HEADER" | sed 's/.*page=\([0-9]*\)>; rel="last".*/\1/')
fi

# ── Fetch repos page by page ────────────────────────────────────────────────
for (( i=1; i<=TOTALPAGES; i++ )); do
  curl -s \
    -H "$AUTH_HEADER" \
    -H "$ACCEPT_HEADER" \
    "${BASEURL}?per_page=${PERPAGE}&page=${i}" \
  | jq -r '.[] | .html_url'
done