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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.35.0/rustyard-cli-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "423e26fbd08ae7aa8a19f3681f84400400c1338d6eed15080d07eb8e7f8a8d02"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.35.0/rustyard-cli-v0.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "4ab122983b6f6bd1b3b4ac758ef63c101162db785206bb7ace0f6323d42f274c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.35.0/rustyard-cli-v0.35.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "5284951a3c8d9c07d87a4b855e87471c9a0f07bc6155dfc19124ed7252308706"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.35.0/rustyard-cli-v0.35.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "0fff76847fa5bf814f11315f39791b9d376c0810d111de4f0df0798de8dcfb6e"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
