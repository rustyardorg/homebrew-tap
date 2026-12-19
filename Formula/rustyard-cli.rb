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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.2/rustyard-cli-v0.38.2-aarch64-apple-darwin.tar.gz"
      sha256 "2dc0a774d3c6ff30c3597ce27e7a128fb5ff6dabe3e97192633b5a522edf8e78"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.2/rustyard-cli-v0.38.2-x86_64-apple-darwin.tar.gz"
      sha256 "6d844b3b709a78b32af15df4829a54b26d45a86d8eb5a726138921de8cad4f6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.2/rustyard-cli-v0.38.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "0b7c138f07c88953173f996d1a8470f5e7387f727c9f15228c1a66e62400a422"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.2/rustyard-cli-v0.38.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "39c1cfc8a317d966519d86b8bf5263ef76533cf6faa4fc274c647c5efcfb7473"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
