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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.2/rustyard-cli-v0.39.2-aarch64-apple-darwin.tar.gz"
      sha256 "d955bbcc3b2ce59682065da6da04378a189d7fec4ee02a893592bc2b65feaab9"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.2/rustyard-cli-v0.39.2-x86_64-apple-darwin.tar.gz"
      sha256 "8f85b7026bc05412de4144c01d314882c6741a62464a18f120c891663cb4617f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.2/rustyard-cli-v0.39.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "140fe234c9a29cdc4aa0612a5a4108f34e809f3077b73858580db18621f9482e"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.2/rustyard-cli-v0.39.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "63d6a491c51c303794d63324e0dead64a190880935655eac890a2355be55a580"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
