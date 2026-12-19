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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.0/rustyard-cli-v0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "c0f2a284fbc041d9c9aa5ba2cc686a7788747521242d3581c804cce4c2f0491b"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.0/rustyard-cli-v0.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "79254dcc33ae20fc748df5adaf8006ee0014f60337344278409e5b01879a32d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.0/rustyard-cli-v0.33.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "29ec0732cdddc347a5cb9873a9ca42c08cb8c0c98086c60aaaeb3f3ffabd97a0"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.33.0/rustyard-cli-v0.33.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "959bdfb3252e193cd57c461d180a0fb5c92f7f92f729beb54536f972f8036cdc"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
