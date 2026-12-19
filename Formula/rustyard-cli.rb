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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.1/rustyard-cli-v0.31.1-aarch64-apple-darwin.tar.gz"
      sha256 "b27832bfe01de68d861c9ece1736d05243a0fb2f8547b67f45d5b2078385e653"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.1/rustyard-cli-v0.31.1-x86_64-apple-darwin.tar.gz"
      sha256 "8c3d87a644e16ac8dc16f9d8b2da184116146cafda9edade5d7ca1f7a3f2377b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.1/rustyard-cli-v0.31.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "4906dcd616346e242ba9c9eb56a9dbae8b7bdfaf135296a09b44bba931de7ecc"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.1/rustyard-cli-v0.31.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "535199a455bc8f0d2d4074ab8b43fc2bed74bf162d2b2f66e8402f51afefab88"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
