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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.4/rustyard-cli-v0.30.4-aarch64-apple-darwin.tar.gz"
      sha256 "09f3071bdee6ac2e98f09f0a7f8dcb8d2380e76ac4d2da2927c5b8850004029f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.4/rustyard-cli-v0.30.4-x86_64-apple-darwin.tar.gz"
      sha256 "7c62aadfca2cc4d7e7c1fa9843755f98deeeb2c89a0635b73fece957bb9dba95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.4/rustyard-cli-v0.30.4-aarch64-unknown-linux-static.tar.gz"
      sha256 "ad6ac37e96ce3e0bb5950aeb02ca04390dc43eec49b14e759697c81d3e74689a"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.4/rustyard-cli-v0.30.4-x86_64-unknown-linux-static.tar.gz"
      sha256 "be821675e60270cfaa57569aa27fdc2d009f3062153a442549d0bab1df90d673"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
