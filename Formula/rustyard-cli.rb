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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.1/rustyard-cli-v0.33.1-aarch64-apple-darwin.tar.gz"
      sha256 "fa202032a866c960f4826daadf214afab3c90f2df32b5b9e816fa4c9d0734dd2"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.1/rustyard-cli-v0.33.1-x86_64-apple-darwin.tar.gz"
      sha256 "c42f9eea89c786e80f3e3931692141c0207251849be22b28546e1d36c3cafe08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.1/rustyard-cli-v0.33.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "fd76afbb5b1cfd9acbeb884f233e1f889621ca83cbe7d2366729c92599928207"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.1/rustyard-cli-v0.33.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "458e2d9f60cf47ac1eac1956e4854272754382e6004ce9c6a1e19393546af068"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
