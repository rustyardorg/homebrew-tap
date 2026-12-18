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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.26.0/rustyard-cli-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "e8f04a08b1f56fda862d013ecae0634b9ffd5339b2ed4940e69d04bc00a12ec6"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.26.0/rustyard-cli-v0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "35beff38ea57814a67a27969f849e1443b4c3b8b80f2aea0902a27d3291a1984"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.26.0/rustyard-cli-v0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d08ed4963e144f004dd3aac227e1b13c6542685bd6e7e7cf34454948f48377f0"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.26.0/rustyard-cli-v0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea057a8d32dee81e5f47f0f79db6d197d1126bb5c7e9bd0585ee70bb8c4dea5e"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
