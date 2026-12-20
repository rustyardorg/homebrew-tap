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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.3/rustyard-cli-v0.39.3-aarch64-apple-darwin.tar.gz"
      sha256 "33c9bb45d518839e99db06e8eae9b91e55f272204fe09bd57869a66e31fa5be7"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.3/rustyard-cli-v0.39.3-x86_64-apple-darwin.tar.gz"
      sha256 "613b2d7be2d9a4a10aa0838d04577c5c1c50a13b28fef2c6701378136bffcaae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.3/rustyard-cli-v0.39.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "de8c0609e514ca22b5a16bec21c0fe7136678e685975f95c564cc23488e6624f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.3/rustyard-cli-v0.39.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "c67b673279ade91e21e32414bb227e83cb5a75b3042870ce1d32901cd5b8d0d3"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
