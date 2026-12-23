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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.0/rustyard-cli-v0.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "09f6a31e486340c6a25cdac7381a47483915eda4625ee1cdf1714e166cdce575"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.0/rustyard-cli-v0.52.0-x86_64-apple-darwin.tar.gz"
      sha256 "210474dcba17e37401d1fffc0d4a6135cf288384e2003b503d25f1899b5bbdfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.0/rustyard-cli-v0.52.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "11df6f69c7dc385ec7e75e89bbfaa8568c699db26fa3b0017fddc324efb2231f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.0/rustyard-cli-v0.52.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "36b4127c0153db255cfc1fe72b0af766aee5f4e7b98d2abd60fc96d0867a4657"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
