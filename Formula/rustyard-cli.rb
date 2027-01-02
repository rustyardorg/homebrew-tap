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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.61.0/rustyard-cli-v0.61.0-aarch64-apple-darwin.tar.gz"
      sha256 "275c4a5265d6b59fa96b5291e3849b2db5ec39efc024a8da80d5e5352ca24cc9"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.61.0/rustyard-cli-v0.61.0-x86_64-apple-darwin.tar.gz"
      sha256 "d542182666528d8c46095972dd009315c7a0b7f92717f37e0bdff47b0226c0b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.61.0/rustyard-cli-v0.61.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "9906e5ffbc9e830a587f42474b7f1b3a55b29eeb0b45e35ded4f0cc8a767dccd"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.61.0/rustyard-cli-v0.61.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "39f388ca489081787840be3bafcebbbfce4fa284037c126fc062db15995837d7"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
