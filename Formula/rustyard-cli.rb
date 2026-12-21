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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.1/rustyard-cli-v0.42.1-aarch64-apple-darwin.tar.gz"
      sha256 "5b044e9be40bc5d3526ef15c612ace45bf8e8a8c29ac9b39911985afeb4f7135"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.1/rustyard-cli-v0.42.1-x86_64-apple-darwin.tar.gz"
      sha256 "a7bb99250bbc4d096cd952b6171b7004a3360a053f87999c488c3a3ce28d4511"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.1/rustyard-cli-v0.42.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "78e5d7dc90a980866d6f0e60ca764c6e9f15d8710c5b35868eec0629529c6ad7"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.1/rustyard-cli-v0.42.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "94c7a19c719c40d1d0b2c6b4ceb9c4ac8e54b394b03565ecfce4559348a77c5b"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
