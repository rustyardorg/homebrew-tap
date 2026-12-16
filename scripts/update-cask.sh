#!/usr/bin/env bash
# Point Casks/rustyard.rb at the latest rustyardorg/rustyard release.
# Prints the new version when it changed; prints nothing when it is current.
set -euo pipefail
cd "$(dirname "$0")/.."

tag=$(gh release view -R rustyardorg/rustyard --json tagName --jq .tagName)
version=${tag#v}
asset=Rustyard-$tag-macos-universal.zip
cask=Casks/rustyard.rb

current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
current_sha=$(sed -n 's/^  sha256 "\(.*\)"$/\1/p' "$cask")

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
# Releases without a macOS app (before v0.3.1) are skipped.
gh release download "$tag" -R rustyardorg/rustyard -p "$asset.sha256" -D "$work" 2>/dev/null || exit 0
sha=$(cut -d' ' -f1 "$work/$asset.sha256")
[ "$current" = "$version" ] && [ "$current_sha" = "$sha" ] && exit 0

# Only a changed release is downloaded, to check the zip against its checksum.
gh release download "$tag" -R rustyardorg/rustyard -p "$asset" -D "$work"
(cd "$work" && shasum -a 256 -c "$asset.sha256" > /dev/null)

sed -i.bak -e "s/^  version \".*\"$/  version \"$version\"/" \
           -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" "$cask"
rm -f "$cask.bak"
echo "$version"
