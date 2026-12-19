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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.0/rustyard-cli-v0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "acb642f292323f6d545b002f50161c80eb99ae867b5a672e65d4bbf307f2d951"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.0/rustyard-cli-v0.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "e048dd7bfc4d5a106b909a9573d9019b54d36a75f7495ec28385a90c06fdf921"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.0/rustyard-cli-v0.31.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "2105634e979408541392120043f1afe8fd6842a1e258cfcf0bd404d522cc169e"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.31.0/rustyard-cli-v0.31.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "d414e7350c99f3c57dfa1813521e13c498bcd1d36f72d0750de0054db7c5fdad"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
