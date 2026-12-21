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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.3/rustyard-cli-v0.42.3-aarch64-apple-darwin.tar.gz"
      sha256 "55139ec3e8ce1ae069dda5d6536e55be958d39972847751b7f860a1801140348"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.3/rustyard-cli-v0.42.3-x86_64-apple-darwin.tar.gz"
      sha256 "94a105adb694256eb66f192fef2ec6edfc3b4baa73bd1d451b22645bcd16076c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.3/rustyard-cli-v0.42.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "8c86d2c58a9a16829b7f74d319035f245e48189c58d3b8d28b0a5a88bb1110d6"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.3/rustyard-cli-v0.42.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "dd9171931d4bfdd44113c7aaf4fb74a9a11435dfb2efe8ddfab914df8ea52ec8"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
