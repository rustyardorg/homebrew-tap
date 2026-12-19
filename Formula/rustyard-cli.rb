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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.2/rustyard-cli-v0.30.2-aarch64-apple-darwin.tar.gz"
      sha256 "f1a833b0bef4d4f32b53a87fbffa5f9780f57da712681cd41dc443920992ba27"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.2/rustyard-cli-v0.30.2-x86_64-apple-darwin.tar.gz"
      sha256 "590391e07e63e19b777641e3a5c7170035580f12fb4feb033ffbfe9caebe2654"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.2/rustyard-cli-v0.30.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "08c3bdcfa18caaff079a8f0d7e742a07af2e815c34f18e48011405546e570c1e"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.2/rustyard-cli-v0.30.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "934aae40939cec2d5fe02b6124f785f214d4a950aee98090587cb14ca791e669"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
