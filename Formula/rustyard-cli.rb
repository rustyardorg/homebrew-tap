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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.1/rustyard-cli-v0.38.1-aarch64-apple-darwin.tar.gz"
      sha256 "216573cf84d53874311f0d59b81f9ade2a0771bea3e9c38dd1065ccabb4918de"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.1/rustyard-cli-v0.38.1-x86_64-apple-darwin.tar.gz"
      sha256 "c24e6d2277bcddaa5962ace9e76b810dec8c5f5f3629ff5f71f78bb98d37ee83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.1/rustyard-cli-v0.38.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "3d2830301527c01fa3c43576b3a9f92da1e57c135c18ed14951fc704e70cde30"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.1/rustyard-cli-v0.38.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "4981a9deb1fc36beb416b92006c3b26100db6fa94f50af6f2f54c42d41649ca1"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
