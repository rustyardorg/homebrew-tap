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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.17/rustyard-cli-v0.42.17-aarch64-apple-darwin.tar.gz"
      sha256 "16e5936b0f39a0f558a737a95ff62dc91b41f0f750db7c64a480862ab02b8625"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.17/rustyard-cli-v0.42.17-x86_64-apple-darwin.tar.gz"
      sha256 "5930a8e9489364cca04de5e1db2ba7d939c7f6159ba2ae1b5971c4ffce8fdb76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.17/rustyard-cli-v0.42.17-aarch64-unknown-linux-static.tar.gz"
      sha256 "0fff3ad6b914a50f0e1e998a7a4d719f719bc3b9e9f4a4e2a141c92933ee887c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.17/rustyard-cli-v0.42.17-x86_64-unknown-linux-static.tar.gz"
      sha256 "31af541a3a6123711628b0d8620221113aeccb8099e741c7c541e0bb45c3a39c"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
