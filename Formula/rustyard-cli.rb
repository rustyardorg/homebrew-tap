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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.0/rustyard-cli-v0.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "4363efc2c164926dcd1fbfb007afb3ce9d9fbd91770daec32cb69a88f145687d"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.0/rustyard-cli-v0.51.0-x86_64-apple-darwin.tar.gz"
      sha256 "71aac5cd6d0c3c102720508609303055cddace1166b6aea5b599c8c8348b6c57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.0/rustyard-cli-v0.51.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "b28192117dcbf10926fe6f03f0fd574b7977f467fe9b3dba30d86a705b1c7ea2"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.51.0/rustyard-cli-v0.51.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "95e1dc54bef72c6741b0e85f78580b86789f4ad2f014d65cbb29cdd27fc6d311"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
