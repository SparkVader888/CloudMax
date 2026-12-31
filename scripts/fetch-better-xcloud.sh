#!/usr/bin/env bash
set -euo pipefail

version="v6.7.13"
expected_sha256="2293b470bae29cd099162e5a28d77fbd532bf75bea9930e7eb5417ff5714db94"
url="https://github.com/redphx/better-xcloud/releases/download/${version}/better-xcloud.user.js"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
destination="${repo_root}/BetterXCloudiOS/Resources/BetterXCloud.js"
temporary_file="$(mktemp)"
trap 'rm -f "$temporary_file"' EXIT

mkdir -p "$(dirname "$destination")"
curl --fail --location --silent --show-error --retry 3 "$url" --output "$temporary_file"
printf '%s  %s\n' "$expected_sha256" "$temporary_file" | shasum -a 256 -c -
install -m 0644 "$temporary_file" "$destination"
