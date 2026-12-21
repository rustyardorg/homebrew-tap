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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.0/rustyard-cli-v0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "862974bb3405a8abd25f5fe46b9a5e1affbf49834dc8a00ae48a9d4e2011567f"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.0/rustyard-cli-v0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "4d6406f87ed07243cb74e020ea63470590d93c95e4f0b53a2fec3e735b805ff0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.0/rustyard-cli-v0.44.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "12ed45ba3cce65fc72ed04df1c7cf5a821a325c277c6914f63122796f439bbce"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.44.0/rustyard-cli-v0.44.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "d4b9f3969c5171d9edc88535142655fa458de1f5a324bcdd9ff4933e39f67785"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
