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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.6/rustyard-cli-v0.38.6-aarch64-apple-darwin.tar.gz"
      sha256 "f185b5fb14633f0a6f7ea2c76b44e9ade26445a765514edb8f7d8e0b7519c36b"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.6/rustyard-cli-v0.38.6-x86_64-apple-darwin.tar.gz"
      sha256 "a30fc2cbf19b01b275c89170cd68d4d208d81a19fd0fd71fc13e57f80069cf69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.6/rustyard-cli-v0.38.6-aarch64-unknown-linux-static.tar.gz"
      sha256 "adeed5a0d18bc2e2b76260c3d503a198b1c19db71e664f8b42fe57dfdd0d8f70"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.6/rustyard-cli-v0.38.6-x86_64-unknown-linux-static.tar.gz"
      sha256 "1befe17daabc257ad85280e928910888f30e0571ad6ca8b8b6fc47075fab56c6"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
