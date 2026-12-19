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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.1/rustyard-cli-v0.37.1-aarch64-apple-darwin.tar.gz"
      sha256 "3e21796bf26fc98739dcdc78d693e42e95b21c425240bcff6b14460e4c904df6"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.1/rustyard-cli-v0.37.1-x86_64-apple-darwin.tar.gz"
      sha256 "f6e756c057f84c58dfd71b64f294f35855b4ce88404dc8168851ff239d0c032f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.1/rustyard-cli-v0.37.1-aarch64-unknown-linux-static.tar.gz"
      sha256 "79558365b6ee1f874425e01c066537e6b4c64bf64596f630f16d0a35fa40e571"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.37.1/rustyard-cli-v0.37.1-x86_64-unknown-linux-static.tar.gz"
      sha256 "6b9495ba332450346cb18f7de28c75ed68c147bb97c834b52fdf6edbff89a629"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
