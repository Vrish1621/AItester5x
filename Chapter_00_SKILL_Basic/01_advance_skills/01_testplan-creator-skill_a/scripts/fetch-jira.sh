#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: fetch-jira.sh <issue-key>

Fetch a Jira issue as JSON using Jira Cloud basic authentication.

Required environment variables:
  JIRA_BASE_URL    Jira site URL, for example https://your-company.atlassian.net
  JIRA_EMAIL       Email address used for Jira authentication
  JIRA_API_TOKEN   Jira API token

Example:
  JIRA_BASE_URL="https://your-company.atlassian.net" \
  JIRA_EMAIL="you@example.com" \
  JIRA_API_TOKEN="your_api_token" \
  ./scripts/fetch-jira.sh PROJ-123
EOF
}

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -ne 1 ]]; then
  usage >&2
  exit 2
fi

issue_key=$1

if [[ ! $issue_key =~ ^[A-Za-z][A-Za-z0-9_]*-[0-9]+$ ]]; then
  printf 'Error: invalid Jira issue key: %s\n' "$issue_key" >&2
  exit 2
fi

: "${JIRA_BASE_URL:?Error: JIRA_BASE_URL is required}"
: "${JIRA_EMAIL:?Error: JIRA_EMAIL is required}"
: "${JIRA_API_TOKEN:?Error: JIRA_API_TOKEN is required}"

base_url=${JIRA_BASE_URL%/}

curl \
  --fail \
  --silent \
  --show-error \
  --location \
  --request GET \
  --url "${base_url}/rest/api/3/issue/${issue_key}" \
  --user "${JIRA_EMAIL}:${JIRA_API_TOKEN}" \
  --header 'Accept: application/json'
