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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.12/rustyard-cli-v0.38.12-aarch64-apple-darwin.tar.gz"
      sha256 "ec6e918bac95d8294dc0ecbdaef8c857d0d647088ce8a1c20035802a5ba66431"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.12/rustyard-cli-v0.38.12-x86_64-apple-darwin.tar.gz"
      sha256 "cf3b23144bb367267d9f96bceec8a769235ea7149f426962ef14bda5ae1853a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.12/rustyard-cli-v0.38.12-aarch64-unknown-linux-static.tar.gz"
      sha256 "8fadbec74968dbbd2acbb59a8fd28ce668b2a6721a35afde9b0c7766ee8446ea"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.12/rustyard-cli-v0.38.12-x86_64-unknown-linux-static.tar.gz"
      sha256 "2d9b2cde4317ccc1006e303251edb100abf7890fef7839796ac325957acf0f89"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
