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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.1/rustyard-cli-v0.39.1-aarch64-apple-darwin.tar.gz"
      sha256 "4d6c7aeca795c5fc0b584c45a4200b39c22d2a6ee7493e29c4c73906745b6387"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.1/rustyard-cli-v0.39.1-x86_64-apple-darwin.tar.gz"
      sha256 "3f039122723e1e33428545429a7dbce1aae0695141401f2f8281cf5d9a4feedc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.1/rustyard-cli-v0.39.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "1785d55f4b6b98abbd6821c4e3707d1d759e88e27005984a4f5fdbfc2be0279c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.1/rustyard-cli-v0.39.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "dbec7c03d849b80b7346e15ff84d095aac18114436ad1cf879054244e565fe37"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
