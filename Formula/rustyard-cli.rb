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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.0/rustyard-cli-v0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "cc912d18673b3856fcc5def12e209349a82494a6d6ef99fa8763d35921480dcb"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.0/rustyard-cli-v0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "93cbc92d925a50c1975c1465745a284f2293f52ad745007f801e22b98856c530"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.0/rustyard-cli-v0.41.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "09de50e9a4416458f2185b89d129f847a5ca87317955a82ed4876b29b558085f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.0/rustyard-cli-v0.41.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "091f6319f3aadc47441f7727e97b17d40246f514904e5b0004664ea6c68e1496"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
