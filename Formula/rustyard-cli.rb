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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.32.0/rustyard-cli-v0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "72197f976290b619ded3d895a481866b5e4dc7085a6b997a7f0f48cfed0740b9"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.32.0/rustyard-cli-v0.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "2189bfc1603f1c27c8f3b32cb08ed61767ac43aa7de9e7d5925316d6c1a40cd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.32.0/rustyard-cli-v0.32.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "76972bd0b7ca8d225d506d494af1f6564167e0c1cb71ca1b928e7bb3903a75fc"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.32.0/rustyard-cli-v0.32.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "d5d0e1e3b27cff38bcd36a8a6f3cefcba8c98f7f4d68cc220f7b1119c7fb9f26"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
