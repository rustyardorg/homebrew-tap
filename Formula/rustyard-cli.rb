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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.4/rustyard-cli-v0.41.4-aarch64-apple-darwin.tar.gz"
      sha256 "ee52a3e1ec5fba55f89277477c2c6d6f33bf18947e1b53b2c3e229c1b124ee5f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.4/rustyard-cli-v0.41.4-x86_64-apple-darwin.tar.gz"
      sha256 "de2f4126be3ce96a18158a58d1d48686cc87c9bbac88930bc8d2445ffdab97ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.4/rustyard-cli-v0.41.4-aarch64-unknown-linux-static.tar.gz"
      sha256 "b6101cb7b4c666dbc1b5871304903d8b4ae81079978b8c3608ca64f29b60a248"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.4/rustyard-cli-v0.41.4-x86_64-unknown-linux-static.tar.gz"
      sha256 "02f37fd9e94236febadb6c4e776c77a956bba1e4eb7e2bf4a667681df28365f2"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
