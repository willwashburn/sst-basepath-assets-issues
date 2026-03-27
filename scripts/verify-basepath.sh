#!/usr/bin/env bash
set -euo pipefail

base_url="${1:-}"

if [[ -z "$base_url" ]]; then
  echo "usage: npm run verify -- https://<deployed-web-url>" >&2
  exit 1
fi

base_url="${base_url%/}"
page_url="${base_url}/example-base-path"

html="$(curl -fsSL "$page_url")"

asset_path="$(printf '%s' "$html" | rg -o '/example-base-path/_next/static/[^"]+\.css' -m 1)"

if [[ -z "$asset_path" ]]; then
  echo "could not find a base-path CSS asset in $page_url" >&2
  exit 1
fi

root_asset_path="${asset_path#/example-base-path}"

base_status="$(curl -s -o /dev/null -w '%{http_code}' "${base_url}${asset_path}")"
root_status="$(curl -s -o /dev/null -w '%{http_code}' "${base_url}${root_asset_path}")"
favicon_base_status="$(curl -s -o /dev/null -w '%{http_code}' "${base_url}/example-base-path/favicon.svg")"
favicon_root_status="$(curl -s -o /dev/null -w '%{http_code}' "${base_url}/favicon.svg")"

echo "page: ${page_url}"
echo "base asset: ${asset_path} -> ${base_status}"
echo "root asset: ${root_asset_path} -> ${root_status}"
echo "base favicon: /example-base-path/favicon.svg -> ${favicon_base_status}"
echo "root favicon: /favicon.svg -> ${favicon_root_status}"
