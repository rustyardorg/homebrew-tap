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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.8/rustyard-cli-v0.42.8-aarch64-apple-darwin.tar.gz"
      sha256 "8a0050cd5fea63d9aca475b9695a03dabd01418d846c2e1316bf5bc52a25130a"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.8/rustyard-cli-v0.42.8-x86_64-apple-darwin.tar.gz"
      sha256 "1da43df9010300ced471cbc38bf00c10cc65b059e2ec21fd5207686ccd008714"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.8/rustyard-cli-v0.42.8-aarch64-unknown-linux-static.tar.gz"
      sha256 "eaab3eb4dfbc233acdfafefe3cfe4b83af3763014f0c057347ed50bb38bf00bf"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.8/rustyard-cli-v0.42.8-x86_64-unknown-linux-static.tar.gz"
      sha256 "a7525892b2aea0270d9038e04ad00d1b03ad9385608c0edbe8b0fe35fd888d81"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
