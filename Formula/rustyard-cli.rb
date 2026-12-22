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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.46.0/rustyard-cli-v0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "786678a078d284753092ff7caf79f58ea43bc40fcc598d8de5742d44da04bc0b"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.46.0/rustyard-cli-v0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "8574031abd4e9306f8ad9aad34c8aa06840593d9bc2246a53250ae6ed0bcd53b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.46.0/rustyard-cli-v0.46.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "ee885f7635a4598662009a48685c823abfd4c8f7aa3df1f28e49a903b1bb5401"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.46.0/rustyard-cli-v0.46.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "2a53ebf738bfdbf05edce81a92b9b43b3b69fc3b1e0ba4f95d9bb2d873d02bed"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
