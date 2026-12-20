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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.1/rustyard-cli-v0.40.1-aarch64-apple-darwin.tar.gz"
      sha256 "0c6563294cf420c5ccf4663524a6339faf92c121088560a9f973aeb3a09f447d"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.1/rustyard-cli-v0.40.1-x86_64-apple-darwin.tar.gz"
      sha256 "73aba2c1a4cea7093cb391e8657b6cbea594fef41f8e661120b0a3c1688d2ccc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.1/rustyard-cli-v0.40.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "97455ec5ec68b2adee2cb3028329b4dfcf7c1d43f4b8937e729a4034d7968ad2"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.1/rustyard-cli-v0.40.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "726b854406995a2831c13e7985c408a6360e73783bc821ae8c58acd851034042"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
