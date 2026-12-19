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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.3/rustyard-cli-v0.30.3-aarch64-apple-darwin.tar.gz"
      sha256 "39d520f01975aa840691ec1e16de867e258cfbedfe9791e622af08d077be3525"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.3/rustyard-cli-v0.30.3-x86_64-apple-darwin.tar.gz"
      sha256 "46a99fa7b0db0c30735eeccb2a7c4e8d964249875572e9cd99709a61b800636b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.3/rustyard-cli-v0.30.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "6df925867597c1f476edcead7db105b704c7ea8e231d838af19237f0acaa5cb2"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.3/rustyard-cli-v0.30.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "cbf248fd64932a7733d6b75ec0193f14ed6f4b1941c01af01903e4713024abcc"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
