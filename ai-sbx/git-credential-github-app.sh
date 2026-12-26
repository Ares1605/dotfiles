#!/usr/bin/env bash
set -euo pipefail

[[ "$1" == get ]] || exit 0
protocol=''
host=''
while IFS='=' read -r key value && [[ -n "$key" ]]; do
    case "$key" in
        protocol) protocol="$value" ;;
        host) host="$value" ;;
    esac
done
[[ "$protocol" == https && "$host" == github.com ]] || exit 0

token="$(github-app-token)"
printf 'username=x-access-token\npassword=%s\n\n' "$token"
