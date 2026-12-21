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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.21/rustyard-cli-v0.42.21-aarch64-apple-darwin.tar.gz"
      sha256 "802c58ecb9abbe7af113bb5429c94dbd135e3436a3941c26ad4cfd729af2ab3b"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.21/rustyard-cli-v0.42.21-x86_64-apple-darwin.tar.gz"
      sha256 "d6a24730bf1c1cf88b722b3b8bd7a92c5b585d55d1f713e6569f7e4ab93d0174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.21/rustyard-cli-v0.42.21-aarch64-unknown-linux-static.tar.gz"
      sha256 "e672c1a120bdc76fa757c1a983f668327d25b646cfb566b18ee9c783e11000c7"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.21/rustyard-cli-v0.42.21-x86_64-unknown-linux-static.tar.gz"
      sha256 "d64f194253d0ad1e8423fe3b6edcd5f97bdd55a702c57bbe3f12d7b7cdba3198"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
