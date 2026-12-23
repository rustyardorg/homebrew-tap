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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.2/rustyard-cli-v0.51.2-aarch64-apple-darwin.tar.gz"
      sha256 "fa3db6f0a54d95d9a6e0756b141f3bdff472aa31de59413ff2d67d21c3122426"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.2/rustyard-cli-v0.51.2-x86_64-apple-darwin.tar.gz"
      sha256 "6b006e78578afb04cf8a073cc6abdb3eb8a3224b56a4283b3c66b96865a4ba61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.2/rustyard-cli-v0.51.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "a997de213fbffedcbcc4af73b08b59cea7a85cfdd5a0954216f62360da40b4a2"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.2/rustyard-cli-v0.51.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "c676a415165d41906478c1bc65595a5ccee9ed17bd3c1956b26a0f7bdbc44013"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
