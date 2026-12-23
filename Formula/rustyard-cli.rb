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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.2/rustyard-cli-v0.52.2-aarch64-apple-darwin.tar.gz"
      sha256 "cbfe30081d544b3876f1f2369746307a14cb28ba019f5667e80cf55fc1fb83fd"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.2/rustyard-cli-v0.52.2-x86_64-apple-darwin.tar.gz"
      sha256 "b65e171e6aa88e8175fc7b24bdd46ddbb2d61829f82d06dc453e26fcfd0a4bad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.2/rustyard-cli-v0.52.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "2c42bc92ebcb363c31400282f74fc4053dc345497f351fa6b4816498334287df"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.2/rustyard-cli-v0.52.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "4a8b8cefe0b79e3ab1117a1afffe44dc0249820a7635f29f0c9937733553c88a"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
