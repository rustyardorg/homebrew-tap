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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.27.0/rustyard-cli-v0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ed798417d115adeec8f4a17990952d596b5d84baa4abfa03d811eb05be8fa89"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.27.0/rustyard-cli-v0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "470985071b6613496636514788afa7e3381f14d5498491c224b2179632baf19d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.27.0/rustyard-cli-v0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "291a3e8483d4c6e2900b59dc381afc2bb1aaae6c04ead99f8d7d49015fe711d0"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.27.0/rustyard-cli-v0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d0fa7af9c29955baca41634c6f9422c9da0abb17193b07ccba71e215a42bb9d"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
