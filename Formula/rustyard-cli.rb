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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.1/rustyard-cli-v0.30.1-aarch64-apple-darwin.tar.gz"
      sha256 "f2061be40289a281b774d3cbec20f6201c12345a4d515fdad662f8548e2d8560"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.1/rustyard-cli-v0.30.1-x86_64-apple-darwin.tar.gz"
      sha256 "c1cca7af9504329dd5694769b02edfece5f4a8399b91b985e2115fa2b349aa47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.1/rustyard-cli-v0.30.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "65ea4c677ecf3bdb5eff2630bf4af5a25ef92d2850faee3cfb32554d472103f5"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.1/rustyard-cli-v0.30.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "bb7cd09bc073a7abe47bf2975ba0b17fb34775dd0607ad8b3f3b9396b8657bbb"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
