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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.56.0/rustyard-cli-v0.56.0-aarch64-apple-darwin.tar.gz"
      sha256 "4cd376cd2d38b09c4f0a3d983dcbb874251c2c80079e4fe4e5f003e24799b91f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.56.0/rustyard-cli-v0.56.0-x86_64-apple-darwin.tar.gz"
      sha256 "4e291c46f160c6f942c3d0903515c56c6fb5fe62316816b762d14a8c3c02bedb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.56.0/rustyard-cli-v0.56.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "83506cfe695670dd9369adff61f5ac395902d69768be246364dc73135f34fe24"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.56.0/rustyard-cli-v0.56.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "1949990505dbf9ca819b3452d819203f2ccac2c86d01e131c4bf7f9051420cfd"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
