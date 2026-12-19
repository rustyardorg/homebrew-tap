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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.34.0/rustyard-cli-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "06e566b9d96fe6fef9ca2ec9d12641b4afa18b8ee1fee1df5319b2311ed3d9a4"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.34.0/rustyard-cli-v0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "cb61951d5bd9720915429a3b90bbb8ff7afd522c943b094b0f5b808f8897a476"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.34.0/rustyard-cli-v0.34.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "148c055eaf58c29d1ed2c9d71854f5a43bb701c0f9ee9962d9a426b534216ae1"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.34.0/rustyard-cli-v0.34.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "386a8f6c1a3a47350ef15dcc0887e1352872b8aa5e63080a3208a4f1e1b179e1"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
