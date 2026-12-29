#!/usr/bin/env bash
# Points the cask at the latest release of plodo. Changes nothing when it already does. Needs gh with GH_TOKEN or a login.
set -euo pipefail

cask="$(dirname "$0")/../../Casks/plodo.rb"
release="$(gh api repos/plodo-io/plodo/releases/latest \
  --jq '[.tag_name, (.assets[] | select(.name == "plodo-macos-aarch64.dmg") | .digest)] | @tsv')"
read -r tag digest <<< "$release"

# Refuse anything unexpected: these two values are written into Ruby that runs on people's computers.
[[ "$tag" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected tag: $tag" >&2; exit 1; }
[[ "$digest" =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "no dmg with a checksum in $tag" >&2; exit 1; }

sed -e "s/^  version \".*\"/  version \"${tag#v}\"/" -e "s/^  sha256 \".*\"/  sha256 \"${digest#sha256:}\"/" "$cask" > "$cask.new"
mv "$cask.new" "$cask"
grep -E '^  (version|sha256) ' "$cask"
