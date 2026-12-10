#!/usr/bin/env bash
# Bumps Casks/camera-graph.rb to the newest Mac release of Camera Graph.
# Usage: bump-camera-graph.sh [--check] [cask-path]
#   --check  only report whether a newer version exists; don't download or edit.
# Writes updated=true|false and version=X.Y.Z to $GITHUB_OUTPUT when set.
set -euo pipefail

check_only=false
if [ "${1:-}" = "--check" ]; then check_only=true; shift; fi
cask="${1:-Casks/camera-graph.rb}"
repo="Remixee/cameragraph-releases"
out="${GITHUB_OUTPUT:-/dev/null}"

auth=()
if [ -n "${GITHUB_TOKEN:-}" ]; then auth=(-H "Authorization: Bearer ${GITHUB_TOKEN}"); fi

# Newest published Mac release: tags like v3.2.0 (Windows builds use windows-v*), with the DMG attached.
tag=$(curl -fsSL "${auth[@]}" -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/${repo}/releases?per_page=30" |
  jq -r '[.[] | select(.draft | not) | select(.prerelease | not)
          | select(.tag_name | test("^v[0-9]+(\\.[0-9]+)+$"))
          | select(any(.assets[]; .name == "Camera-Graph.dmg"))]
         | sort_by(.tag_name | ltrimstr("v") | split(".") | map(tonumber)) | last | .tag_name // empty')
if [ -z "$tag" ]; then echo "No Mac release with Camera-Graph.dmg found" >&2; exit 1; fi

new="${tag#v}"
current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
newest=$(printf '%s\n%s\n' "$current" "$new" | sort -V | tail -n 1)

if [ "$new" = "$current" ] || [ "$newest" != "$new" ]; then
  echo "camera-graph is up to date at ${current} (newest Mac release: ${new})"
  echo "updated=false" >> "$out"
  exit 0
fi

echo "camera-graph ${current} -> ${new}"
echo "updated=true" >> "$out"
echo "version=${new}" >> "$out"
if [ "$check_only" = true ]; then exit 0; fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "${tmp}/Camera-Graph.dmg" \
  "https://github.com/${repo}/releases/download/${tag}/Camera-Graph.dmg"
sha=$(shasum -a 256 "${tmp}/Camera-Graph.dmg" | cut -d ' ' -f 1)

sed -i.bak \
  -e "s/^  version \".*\"$/  version \"${new}\"/" \
  -e "s/^  sha256 \".*\"$/  sha256 \"${sha}\"/" \
  "$cask"
rm -f "${cask}.bak"
echo "Updated ${cask}: version ${new}, sha256 ${sha}"
