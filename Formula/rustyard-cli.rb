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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.1/rustyard-cli-v0.41.1-aarch64-apple-darwin.tar.gz"
      sha256 "05aca5ece990e0c3ce2332ac9dcfa97e0b2cdbc23467e6e23ae041223a2e0d81"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.1/rustyard-cli-v0.41.1-x86_64-apple-darwin.tar.gz"
      sha256 "9e9daa3012c9dad4c729dc1fc84b9632ff1db32855319e15779ce67e4f9e7b3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.1/rustyard-cli-v0.41.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "5da42c126fab83d00c3e2b996907eb6e1654e6c5a9b2a40d65b2a3b26a71bce4"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.1/rustyard-cli-v0.41.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "56d0d2c773082595a66bb519b08e04008ba9431bde41f2f3aa2020c6946fe45f"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
