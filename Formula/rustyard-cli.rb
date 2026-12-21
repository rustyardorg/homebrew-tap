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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.1/rustyard-cli-v0.43.1-aarch64-apple-darwin.tar.gz"
      sha256 "45ad849662f2b42f12b2434cce91b0fe839a8d5233ce615cf68b1c6686d767d4"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.1/rustyard-cli-v0.43.1-x86_64-apple-darwin.tar.gz"
      sha256 "ac7eede3d37d30c4682feaa40c2fe317bf9a0d4de9b5c29a5cd4cedb6e18958e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.1/rustyard-cli-v0.43.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "e09a3b6f1ec71fb8178150f47e6f68c74e710dad4f87bd8d7ddf2cb0bc6492da"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.1/rustyard-cli-v0.43.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "e7a1d34ebbbd0cbc4f250dd5bb41c2ae1dc25a5428ebee8cdc93c3babb53e619"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
