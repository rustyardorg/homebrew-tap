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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.3/rustyard-cli-v0.53.3-aarch64-apple-darwin.tar.gz"
      sha256 "9c0b735838fb715f24a4f923981bd0f17f92c7ac84970679eaf6369a07fea3a8"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.3/rustyard-cli-v0.53.3-x86_64-apple-darwin.tar.gz"
      sha256 "d7cfed99951ea3df19d9cdde2df600a2afaac471ad95eb9be029f8e964a5ce5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.3/rustyard-cli-v0.53.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "e8d1782d5702fe118db975ab2c761fe0981ba4f2b3d9fe61644422bde99823ee"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.3/rustyard-cli-v0.53.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "091dd2887e8c02f668a42209b0cf0c6bcfcaece63a007daa344f969ed6a7b2e9"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
