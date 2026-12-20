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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.0/rustyard-cli-v0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "86c6848a290ab7adb8217720cc2c18da813bda973a6c3d684a3b07d8079d7897"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.0/rustyard-cli-v0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "46b5cb8ef0fd17eacdc15d127bc477e65c29158180dee61b1f798e62ceeac6cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.0/rustyard-cli-v0.39.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "cf84cb045c0bd43255e4d3e824b0f9882f19596244d43fb76c8f57609c02a1bd"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.39.0/rustyard-cli-v0.39.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "52922afe90ba528e70bd9f5a5e3aaa1470806304510465479f967fd66792ee38"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
