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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.5/rustyard-cli-v0.42.5-aarch64-apple-darwin.tar.gz"
      sha256 "c3ea0081b2d436d6b1ef109a6831c8b0b16515f0dd8312364b2e7c815d63b619"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.5/rustyard-cli-v0.42.5-x86_64-apple-darwin.tar.gz"
      sha256 "d465cba92a9ad2b61c720520a7a72f7e176862ece354621caba4ade21423c86d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.5/rustyard-cli-v0.42.5-aarch64-unknown-linux-static.tar.gz"
      sha256 "fd5973e93e38dd4c456c875669b6ac7a6e966fdde92b5cd5acc814dd8fa79071"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.5/rustyard-cli-v0.42.5-x86_64-unknown-linux-static.tar.gz"
      sha256 "48d016b437d4c017fefcf80ef730fce5fc3e9544040d545c4fcf48a57573b627"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
