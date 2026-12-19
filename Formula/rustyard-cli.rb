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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.10/rustyard-cli-v0.38.10-aarch64-apple-darwin.tar.gz"
      sha256 "0b8399074abc865395e96bcec845e5f3e1b3712fd32fa7a1a36333c4355db075"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.10/rustyard-cli-v0.38.10-x86_64-apple-darwin.tar.gz"
      sha256 "45f0401bb7ceb29d20b7671c80c2e34d6617e090c75b74e6cd758b90cb16495f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.10/rustyard-cli-v0.38.10-aarch64-unknown-linux-static.tar.gz"
      sha256 "464d5ec9c2588069f0264ef96d2ce8f978e34e064fa8b69aa8eb2da092051f9a"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.10/rustyard-cli-v0.38.10-x86_64-unknown-linux-static.tar.gz"
      sha256 "61d8f81609511a98bf1ee253de3121bd84dbe489328ed7a039d1514a7fa4124f"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
