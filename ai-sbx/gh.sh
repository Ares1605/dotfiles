#!/usr/bin/env bash
set -euo pipefail

GH_TOKEN="$(github-app-token)"
export GH_TOKEN
exec /usr/bin/gh "$@"
