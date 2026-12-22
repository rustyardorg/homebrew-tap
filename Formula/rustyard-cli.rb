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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.1/rustyard-cli-v0.51.1-aarch64-apple-darwin.tar.gz"
      sha256 "e52c8e10363a755ea7004ec68510d388c9ea14d813c2e8131fdcfab5cbdb8518"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.1/rustyard-cli-v0.51.1-x86_64-apple-darwin.tar.gz"
      sha256 "4a5b509569f2679e09034dbdcb77931b6e44f74730df6798204667961424f33b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.1/rustyard-cli-v0.51.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "cc4b80cb2150d4625212cfc86dfa9936fb34b996db42ad484706977e334f1a02"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.1/rustyard-cli-v0.51.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "ec10d554d4179fab328310fcf655c4cdad7e48074d9634d4673554152f8e6297"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
