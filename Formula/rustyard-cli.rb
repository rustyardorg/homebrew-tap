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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.57.0/rustyard-cli-v0.57.0-aarch64-apple-darwin.tar.gz"
      sha256 "014eb7b7b5855c0abba7c68fe1449da267ee1fd0869ff5cb6477800b7688e154"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.57.0/rustyard-cli-v0.57.0-x86_64-apple-darwin.tar.gz"
      sha256 "64c22a7a14b86db15a9ffbaee0489137caebddb181e56b2069c23490b3fce94e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.57.0/rustyard-cli-v0.57.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "fa426c5284fa91be0a8478585f8186879f375ead3347eb1f51f1ed7e4419780d"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.57.0/rustyard-cli-v0.57.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "523b9ff23698f1b0aa582739f5d074460f4c0c374ec35818bdc1378540e2fe4d"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
