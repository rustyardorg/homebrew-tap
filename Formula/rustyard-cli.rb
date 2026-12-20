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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.2/rustyard-cli-v0.41.2-aarch64-apple-darwin.tar.gz"
      sha256 "63ed9a9a2844dd7e08515550c817dde80bf762fdc6f1a59964e65612be600380"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.2/rustyard-cli-v0.41.2-x86_64-apple-darwin.tar.gz"
      sha256 "3094c70a9a26f42e9b114c374f465a0f2896b77cfe3d984cbd0db0e5ff9ad588"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.2/rustyard-cli-v0.41.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "72deda3e65a40276cda7c17b3dabb2d07bee5e9fdd17e328f51f91c70dd7e3d0"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.2/rustyard-cli-v0.41.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "31e942f8dfcd0c23177dc4fc95264998b2bfb902279033d4d4f4e45b79ebad01"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
