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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.4/rustyard-cli-v0.42.4-aarch64-apple-darwin.tar.gz"
      sha256 "7e48c08dde27d021b92708ab870897bc4a390d41221e6b296ae40459b22daf6f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.4/rustyard-cli-v0.42.4-x86_64-apple-darwin.tar.gz"
      sha256 "5ba7d5c58dbdca3dcaf82b3382249f50bdef7e1a8ccca2dbd12eec368d421584"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.4/rustyard-cli-v0.42.4-aarch64-unknown-linux-static.tar.gz"
      sha256 "718e70440bd73d2361ab5a8b7ce592f90407018714ed1ec95c5f7ded310202d4"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.4/rustyard-cli-v0.42.4-x86_64-unknown-linux-static.tar.gz"
      sha256 "0663fb00576908092ea93e56c1b97c307600f56a82ac959e413b983efed36528"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
