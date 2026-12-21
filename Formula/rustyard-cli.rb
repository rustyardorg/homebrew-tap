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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.0/rustyard-cli-v0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "12a24d83de79cc9a6242c63456be45e8ff168fad3440ffc4fcc91c262bd3868b"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.0/rustyard-cli-v0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5a456cd4b27a46c7a064d94c1a99d920a69786723050df8e48d5c9189ed28ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.0/rustyard-cli-v0.43.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "3cae56aa2b51e30fd4c8c804a0bd3096a4c98a958a289dce71d2a88611d25680"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.43.0/rustyard-cli-v0.43.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "d79c81a654aa125fddaf90cfefd77f4c8fa34bd0e3b5299c2fac7fd1ebf16ddd"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
