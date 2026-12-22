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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.48.1/rustyard-cli-v0.48.1-aarch64-apple-darwin.tar.gz"
      sha256 "ba957f79964d5396dc3b006ef8a6bb62c856df4753429be79b2cb2c8c694abec"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.48.1/rustyard-cli-v0.48.1-x86_64-apple-darwin.tar.gz"
      sha256 "6419c47bb7fc9fccaee0905c147df1684a5022b133ef2c91f596b3ec6138db31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.48.1/rustyard-cli-v0.48.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "c197022008e3942c67a58c5e5867dae27327d87be92486e1957081768657e05c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.48.1/rustyard-cli-v0.48.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "a08a5872c1b39c22b3bbc2a4eca6bd17e17774a2123af0dfcd22557585f8160a"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
