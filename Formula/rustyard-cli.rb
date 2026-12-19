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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.4/rustyard-cli-v0.38.4-aarch64-apple-darwin.tar.gz"
      sha256 "ff885ea89cb9e225932c03a94a5d0608e101dfafcfcafe8e116f797f9bb92baa"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.4/rustyard-cli-v0.38.4-x86_64-apple-darwin.tar.gz"
      sha256 "99b2c81fd35a29dc9ddf1a947ac397b8e9994210aff93edd6106c72d1830e27d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.4/rustyard-cli-v0.38.4-aarch64-unknown-linux-static.tar.gz"
      sha256 "e19ea5fe5a9e4aef188f0f26128b3efa3d7fc5541596c0839f2603f1f8d8154d"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.4/rustyard-cli-v0.38.4-x86_64-unknown-linux-static.tar.gz"
      sha256 "9203360a8e6718b3a4bd344f1fb1ab58f9248a7f6534a94edbfc570e3a802c27"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
