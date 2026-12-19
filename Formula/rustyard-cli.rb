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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.2/rustyard-cli-v0.37.2-aarch64-apple-darwin.tar.gz"
      sha256 "86bfe81a646c200b84df7a374fc6d621e47a2a171efa61838700048305ce6af4"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.2/rustyard-cli-v0.37.2-x86_64-apple-darwin.tar.gz"
      sha256 "9b9e71c65ac8470c6dd80dbdc8b910f9836101e47e84e2f6026df9e7e9eccf24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.2/rustyard-cli-v0.37.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "1d14490694bfdf5f810bc18b3209717284c9018534dc17b0feb8bdb27fa72065"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.2/rustyard-cli-v0.37.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "b2d3c23a6243865dff09e82160dbd69bce92abe2d842367eebd0789398ed5993"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
