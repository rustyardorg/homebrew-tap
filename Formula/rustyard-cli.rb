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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.1/rustyard-cli-v0.44.1-aarch64-apple-darwin.tar.gz"
      sha256 "d52e4a9c30827b4b8191fc220b1b292aef453615f3d10cda763c07b608b7386a"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.1/rustyard-cli-v0.44.1-x86_64-apple-darwin.tar.gz"
      sha256 "8b19e52a67e6a0b2faee2b55f65d926f24344bdc649703e381c9c7cf75f3ee34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.1/rustyard-cli-v0.44.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "d50a9b0b31cdda2a9a3ac4bb311f613a396cdb79673458816508387418064c6e"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.1/rustyard-cli-v0.44.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "67674d0b440058d9b0a7c9dcbe08afd8c7b8aef9470a3006f83124cdf49744b9"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
