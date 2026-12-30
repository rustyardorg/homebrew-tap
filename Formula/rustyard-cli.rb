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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.58.0/rustyard-cli-v0.58.0-aarch64-apple-darwin.tar.gz"
      sha256 "ff3323954cc44a571599967e797f48a13edd2b5da2736a89c58590fe468a9d2f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.58.0/rustyard-cli-v0.58.0-x86_64-apple-darwin.tar.gz"
      sha256 "b3e6dabadb36da5bbaac93a6f1428ba1608dd36ff7994a224253cf23d247da39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.58.0/rustyard-cli-v0.58.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "36b7bacda02e5bc7edadbe98b84d1ab7a2bb130b318240c6d7d2f7b559cb8590"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.58.0/rustyard-cli-v0.58.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "d4e5e9b29e02018de332d2cd4c3e882279adcad16215f57dfe735abd25b39609"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
