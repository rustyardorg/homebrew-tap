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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.5/rustyard-cli-v0.38.5-aarch64-apple-darwin.tar.gz"
      sha256 "4ac559523039bc38766974abd9673d273eb43b3ce21ca7ef440226bcc6c8c53c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.5/rustyard-cli-v0.38.5-x86_64-apple-darwin.tar.gz"
      sha256 "21d843ce906f1ca8c8d8dbe1697b9b5adc587d8cd2cc751082cbfbffe937affc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.5/rustyard-cli-v0.38.5-aarch64-unknown-linux-static.tar.gz"
      sha256 "c1cc5d36a63e4d6eec010d38bd9924c1525d0a8fba88c6b3e59a5843a91982bc"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.5/rustyard-cli-v0.38.5-x86_64-unknown-linux-static.tar.gz"
      sha256 "f31b8417f63350b4266fc04e34c7b9624ae874303b296004556c869dd0930fd4"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
