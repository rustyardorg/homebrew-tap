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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.3/rustyard-cli-v0.37.3-aarch64-apple-darwin.tar.gz"
      sha256 "210c4a7c6aa3b7c8d013f36aebb5066dc300a4b1bad30a6f4f1e1a90beb8d564"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.3/rustyard-cli-v0.37.3-x86_64-apple-darwin.tar.gz"
      sha256 "947c55b831c6fa3f3d024f208513cadd0d120f2850f3c6ff28f03631dc879343"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.3/rustyard-cli-v0.37.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "51b9986a78d2065b277d50432caf7ade42ee04cb2716f399cbe81e2f90119f75"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.3/rustyard-cli-v0.37.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "e51540f7b1c99525e90cf09c8b88ed62c41a7db5965b12ebf28ffd2564ee2b9f"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
