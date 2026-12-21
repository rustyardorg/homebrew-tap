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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.16/rustyard-cli-v0.42.16-aarch64-apple-darwin.tar.gz"
      sha256 "c777c8a6850cd3454cba9cf15f2ec508fa6c0ee7de055a44505e4561272e44be"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.16/rustyard-cli-v0.42.16-x86_64-apple-darwin.tar.gz"
      sha256 "e32cac3f8dd5e09e6f45459119de9624bf9224734c548191aa9cd00160032653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.16/rustyard-cli-v0.42.16-aarch64-unknown-linux-static.tar.gz"
      sha256 "93a136ac6074d5b540d66c208725392f6cbc2115ae772f2a9b1b19568a048fad"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.16/rustyard-cli-v0.42.16-x86_64-unknown-linux-static.tar.gz"
      sha256 "fa4ffae10c4d004d3e051c2aef92bf6d6f8b4b0977865055d83a645a0fbd63c7"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
