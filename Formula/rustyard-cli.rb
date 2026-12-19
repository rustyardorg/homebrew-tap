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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.0/rustyard-cli-v0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "18c9ccd522faaf4a3740b6262c6d4417d43764a74aede5ffb22e0b2bcf931f30"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.0/rustyard-cli-v0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "42428c1f3360c15fed005bf19100809a3ca1329aa0151cbb697676b777a3fb5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.0/rustyard-cli-v0.37.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "63a8dc78d07475bcaddfe1e5b56987d5e9fd2a6cc673d66f25574a38b99092c3"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.0/rustyard-cli-v0.37.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "ac8d4846a71b80ee9929c1c0bc934ec026af1977b455e33153942a3bb6d11997"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
