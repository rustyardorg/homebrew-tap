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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.0/rustyard-cli-v0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "a10cca6241541e7931a84adcfd94cdc7687c9ec831ec7b62fb89416ca054c1bd"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.0/rustyard-cli-v0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "6749ee31ecbffd1164962dd7f8a9595c25d4800370af8b3418c5525164a1156a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.0/rustyard-cli-v0.38.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "9a7db905fa26da39a2d083f4a49dba1eb8dbb19d895901758b780348fcf1b731"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.0/rustyard-cli-v0.38.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "718cb2ff0f11c6e3d62c74e8df05a84a2189c61ddb57f683f56544d72794166c"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
