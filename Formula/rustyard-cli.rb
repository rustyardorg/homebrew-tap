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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.59.0/rustyard-cli-v0.59.0-aarch64-apple-darwin.tar.gz"
      sha256 "565174c7020b9d96e23b513e459c9914819ee5338fb49cd9d159d314e0f301b1"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.59.0/rustyard-cli-v0.59.0-x86_64-apple-darwin.tar.gz"
      sha256 "9ac10575da43de164a3d4b55d3207ee2455ea576ea149161bfa53ce2184e8f42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.59.0/rustyard-cli-v0.59.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "8516b12bb738fe2c7e696bb17c2b54af4d9723ac93022827ccfe854d06bfc460"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.59.0/rustyard-cli-v0.59.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "0c8a1e5ad117d15eb896c040b168bfafef812f7e7390b5e3ae3e606297d56c30"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
