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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.47.2/rustyard-cli-v0.47.2-aarch64-apple-darwin.tar.gz"
      sha256 "de15eda429728bac88d11841970aa8eafa1f2fd9e4b0f5adc2bd6598f24e2214"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.47.2/rustyard-cli-v0.47.2-x86_64-apple-darwin.tar.gz"
      sha256 "c24a68a21f974fd9b25910e25898fb515d6a15f98d240d6cdd908e06f5051003"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.47.2/rustyard-cli-v0.47.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "f073622be7abd2194163639576c6c5e4b0380a9c19d9f928987e0b18d53500bb"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.47.2/rustyard-cli-v0.47.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "ecf1f91ade2d099df54f11c071314f0bae52c97ac1d7927427fcf1b70136a4dd"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
