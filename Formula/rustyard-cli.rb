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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.8/rustyard-cli-v0.38.8-aarch64-apple-darwin.tar.gz"
      sha256 "cd1593ba4a6a34d69d9bf2068dcd420a6c170fabe43273c93d2671f1efa2ee66"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.8/rustyard-cli-v0.38.8-x86_64-apple-darwin.tar.gz"
      sha256 "93eb842b048b83dee491f3203f4e6a9252917e35af5ab5412db593c131a44c6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.8/rustyard-cli-v0.38.8-aarch64-unknown-linux-static.tar.gz"
      sha256 "3652da95cc8b1b669c12f39c1131d84d790faae2f0437a8a6dab786b4538d3de"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.8/rustyard-cli-v0.38.8-x86_64-unknown-linux-static.tar.gz"
      sha256 "4953bbd57a1d3c176da6acbcc9ab249e92607a3cfbca70ccc05fd79f6da44b65"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
