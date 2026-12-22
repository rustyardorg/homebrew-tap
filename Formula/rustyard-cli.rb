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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.49.1/rustyard-cli-v0.49.1-aarch64-apple-darwin.tar.gz"
      sha256 "6f39de4cb0ac76aefd46883e8cbc6967e3e49839175c411f167620a7633e396e"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.49.1/rustyard-cli-v0.49.1-x86_64-apple-darwin.tar.gz"
      sha256 "79588a252d0e2a86b8cb3b5a28ce2e0e063b0c3d0a1d308c22f97e61d114a04f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.49.1/rustyard-cli-v0.49.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "9f02f5d96b528b955e42b919b460392a073c61c718303f7209b8e44168202429"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.49.1/rustyard-cli-v0.49.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "c4a18aa4629f40be524f7e66e39f4119afa46b77649ff5e0d692cdf544fa14e8"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
