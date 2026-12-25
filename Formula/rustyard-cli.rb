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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.1/rustyard-cli-v0.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "63f94aac63e85658e14aba267c416d1cb27622a653a2342b117aa42a820045c6"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.1/rustyard-cli-v0.53.1-x86_64-apple-darwin.tar.gz"
      sha256 "8023dfee3d1b46f382b43b0b21f2450eba444e94c168e3a409ca2fad87744856"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.1/rustyard-cli-v0.53.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "a7ddcb38c272c1d3d01bb13fdeacb3a18dbe41cb08f6917afa171e6652ba4290"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.1/rustyard-cli-v0.53.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "7a72eb08d7846ad1b075e990034dd28a886219c78aecdf7b766b0c97cda83d5c"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
