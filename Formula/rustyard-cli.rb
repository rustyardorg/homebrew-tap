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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.7/rustyard-cli-v0.38.7-aarch64-apple-darwin.tar.gz"
      sha256 "d2f274a0151f676c112480f5de6fb18130e31ad56e455239d518c5d756f26bea"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.7/rustyard-cli-v0.38.7-x86_64-apple-darwin.tar.gz"
      sha256 "eebe51f32e973a341aa1aae8b58016b6a2b10ec2135612fe2b9806de980a1145"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.7/rustyard-cli-v0.38.7-aarch64-unknown-linux-static.tar.gz"
      sha256 "893cca5373d20227188e2aa9a05bc275dde73b68b44c831b2dfef0193dc0d8d3"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.7/rustyard-cli-v0.38.7-x86_64-unknown-linux-static.tar.gz"
      sha256 "7b50f385ed4aa50ea16486cedb09bd4365a83a04556e490e9459553dea5a6394"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
