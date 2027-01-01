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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.60.0/rustyard-cli-v0.60.0-aarch64-apple-darwin.tar.gz"
      sha256 "4469fb3b757d7b255e7781752a72e539fc7463345a02bc5a6efe67e2f0ff9721"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.60.0/rustyard-cli-v0.60.0-x86_64-apple-darwin.tar.gz"
      sha256 "55a14ad67a2ea012809c6a25306f1fd7f683c83588f952f0476a65eda7755e92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.60.0/rustyard-cli-v0.60.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "e102d234af13059430e8ea3c407b6b22abe229f156b747b0cd7afac3daede19c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.60.0/rustyard-cli-v0.60.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "a4707b000303db20b618d16c2936d6dc734198b7ab63611d5de107ee6bb7b2c4"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
