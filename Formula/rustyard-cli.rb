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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.0/rustyard-cli-v0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "5ac2c9d379bdf01a0bb9b24bbeba9079385a7d7831c24c1abf4e99d5c5d7d095"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.0/rustyard-cli-v0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "97361341d7f8079d70b08ecbe18ca1c84a68cb2e8256ae316c5ad60704abc2fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.0/rustyard-cli-v0.40.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "d79d6b7b92d9cddd9e062c73b6a16558b8c92c32be55956b66cf7ecf73364e19"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.40.0/rustyard-cli-v0.40.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "ca0356ca80196fd9d107466eb04eca9ac7c2ca24aa3a1c7995ec1d5af564cdec"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
