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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.36.0/rustyard-cli-v0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "150978f052e90f47178ee6b8c597316e6e01fcbbe616532f5dbafd9ca9b1bbf1"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.36.0/rustyard-cli-v0.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "fbdfcde42e9c899e2afc5f5f17e83287873e16712a016c0d9d41bbfce38b2ed5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.36.0/rustyard-cli-v0.36.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "7ccbde6db065eb2adf43eec9cf3dcf72656d22f283691eafe3c5d7369b0cd373"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.36.0/rustyard-cli-v0.36.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "b3505b650d2e2a9e986cfcc487e606a884cb3629eb590e19ee869978382c1dc4"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
