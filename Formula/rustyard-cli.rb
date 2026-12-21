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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.0/rustyard-cli-v0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "d611f445f348c589b6ee388ca03006b4ef60b9e8ffd14bd14c07b7ceb9d9f927"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.0/rustyard-cli-v0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "576ac7e7d0e70149343e2eabe3b93bbd4142074568fb3c7ff48d0896e0dd782a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.0/rustyard-cli-v0.42.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "0be13f9a1b930f111d56382f2341d479ec137bbef20315fa4e9bc4b4e67b188c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.0/rustyard-cli-v0.42.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "eee0eedaf362f9238022400c34d34829a2ec8c2f6c8673b99c6a7648b13aeba7"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
