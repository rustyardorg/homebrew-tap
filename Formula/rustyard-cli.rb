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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.55.0/rustyard-cli-v0.55.0-aarch64-apple-darwin.tar.gz"
      sha256 "409f9985b50b2d201ff970af5119a7cfe6eaa00a23d3ebd2c59c7e4c8a7b5125"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.55.0/rustyard-cli-v0.55.0-x86_64-apple-darwin.tar.gz"
      sha256 "10ce16776668f0dbf1079a5fd77624b9d61098a44c46dc743b19ccc6d878796d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.55.0/rustyard-cli-v0.55.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "332198b3ee33a3c2fc5eceb2a5c01e4312c16b6a720513cd9686b39ec8ae71d0"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.55.0/rustyard-cli-v0.55.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "f5e4869f26883f686cddf872dd76554d88ab2041ce6751cf633db1fd74f50fa1"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
