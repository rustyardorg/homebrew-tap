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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.1/rustyard-cli-v0.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "230ebe32c06721cac1b9016c1e57dccb8b0f814b7eb5ebe53576ed90282076f7"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.1/rustyard-cli-v0.52.1-x86_64-apple-darwin.tar.gz"
      sha256 "33df07199de1139f191a0fbc6bd10766a38ed08f7c6a70044a2f919ee11af3b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.1/rustyard-cli-v0.52.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "0624d4e9e8a0adefe9ddcbda9eaf9aeccc4de3e27402e3c3db400cfd2eec4db2"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.1/rustyard-cli-v0.52.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "d8a66a6f2dfb40651288740d1f2cdaa38de608bd421777840cc9f94f4e126388"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
