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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.11/rustyard-cli-v0.38.11-aarch64-apple-darwin.tar.gz"
      sha256 "8333a1c87350a89665d9657980fb66c15d7db7edd363e6c413f5a8ee098f9d27"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.11/rustyard-cli-v0.38.11-x86_64-apple-darwin.tar.gz"
      sha256 "3c7ca2f53b77efa2f41faabd3b886eae62028f62d28d851c95aff1fbb405b9fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.11/rustyard-cli-v0.38.11-aarch64-unknown-linux-static.tar.gz"
      sha256 "ac0a1488740d61b0c757119100baa56d4dd415227d17084b72c00d78a8ae7857"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.11/rustyard-cli-v0.38.11-x86_64-unknown-linux-static.tar.gz"
      sha256 "9a2ab7b1500afc7fa95f0b7891af4b7ac142a4d32f23d76315d1ac525409f60e"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
