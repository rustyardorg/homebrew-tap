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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.3/rustyard-cli-v0.38.3-aarch64-apple-darwin.tar.gz"
      sha256 "2b8162a651c2eee004b38a8d4396149e659b495f8d8d9d400a18daf8928309fc"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.3/rustyard-cli-v0.38.3-x86_64-apple-darwin.tar.gz"
      sha256 "77381ba4f6390aae0c4fbc2bb967ea08477283a1e7a23f57fa8dada6b99be9cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.3/rustyard-cli-v0.38.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "fb887bf76badb30b98329661cf2d3cfc2e4efd0fb2c7eb70f54c77c72a96054d"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.3/rustyard-cli-v0.38.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "cdbc27a124c57248eca8876582198f2a08fe2ea28b30bee4045cfb96917c8d3f"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
