#!/usr/bin/env bash
# Write Formula/rustyard-cli.rb for the latest rustyardorg/rustyard release.
# Prints the new version when it changed; prints nothing when it is current
# or the release has no command-line edition (before it existed).
set -euo pipefail
cd "$(dirname "$0")/.."

tag=$(gh release view -R rustyardorg/rustyard --json tagName --jq .tagName)
version=${tag#v}
formula=Formula/rustyard-cli.rb
base=https://github.com/rustyardorg/rustyard/releases/download/$tag

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "$tag" -R rustyardorg/rustyard -p "rustyard-cli-$tag-*.tar.gz.sha256" -D "$work" 2>/dev/null || exit 0

asset() { echo "rustyard-cli-$tag-$1.tar.gz"; }
sha() { cut -d' ' -f1 "$work/$(asset "$1").sha256"; }
for target in aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-static x86_64-unknown-linux-static; do
  [ -f "$work/$(asset "$target").sha256" ] || exit 0
done

cat > "$work/formula.rb" <<RUBY
class RustyardCli < Formula
  desc "App store and package manager for applications written in Rust"
  homepage "https://rustyard.store"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "$base/$(asset aarch64-apple-darwin)"
      sha256 "$(sha aarch64-apple-darwin)"
    end
    on_intel do
      url "$base/$(asset x86_64-apple-darwin)"
      sha256 "$(sha x86_64-apple-darwin)"
    end
  end

  on_linux do
    on_arm do
      url "$base/$(asset aarch64-unknown-linux-static)"
      sha256 "$(sha aarch64-unknown-linux-static)"
    end
    on_intel do
      url "$base/$(asset x86_64-unknown-linux-static)"
      sha256 "$(sha x86_64-unknown-linux-static)"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
RUBY

[ -f "$formula" ] && cmp -s "$work/formula.rb" "$formula" && exit 0

# Only a changed release is downloaded, to check every file against its checksum.
for target in aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-static x86_64-unknown-linux-static; do
  gh release download "$tag" -R rustyardorg/rustyard -p "$(asset "$target")" -D "$work"
  (cd "$work" && shasum -a 256 -c "$(asset "$target").sha256" > /dev/null)
done

mkdir -p Formula
mv "$work/formula.rb" "$formula"
echo "$version"
