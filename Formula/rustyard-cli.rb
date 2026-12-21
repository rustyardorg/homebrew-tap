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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.2/rustyard-cli-v0.42.2-aarch64-apple-darwin.tar.gz"
      sha256 "062951e0a7f7dcf8a4906d17aedc8890b767504d22e6ca9e57d3b7a4226880de"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.2/rustyard-cli-v0.42.2-x86_64-apple-darwin.tar.gz"
      sha256 "396536fe58082ca539279236d946f8e0714a5d4d75143f884c92bdec293d851d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.2/rustyard-cli-v0.42.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "6d1058091b91bee3f2a0789097ca22735fa3108e23ca93085bc8d08167438fe4"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.2/rustyard-cli-v0.42.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "6ad3a718cb11eefcdee2f2201c2dd1863843bbef48f96e3c0b0dca26aab04e8f"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
