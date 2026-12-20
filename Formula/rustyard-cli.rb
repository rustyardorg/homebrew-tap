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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.3/rustyard-cli-v0.41.3-aarch64-apple-darwin.tar.gz"
      sha256 "16f38bcc8c65cb127fc67d482ff182dd98f7adee4e289b8231e868e7cf8f23f1"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.3/rustyard-cli-v0.41.3-x86_64-apple-darwin.tar.gz"
      sha256 "b69cf7239f603ae360f4da5df43937f7dee3a98afbb4f753fa5799630a83f197"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.3/rustyard-cli-v0.41.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "efbbce7a047605ea8cc0b1b665b094d1762f44022e624f1a2f5dda7b94d4e97b"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.41.3/rustyard-cli-v0.41.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "247ff8418bbb62420f974dd83acb8d92beb53ea9f4826cf7981c90121929ce30"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
