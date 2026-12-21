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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.13/rustyard-cli-v0.42.13-aarch64-apple-darwin.tar.gz"
      sha256 "7c587bcb5cf1208f6e2f278ac01b262f5ec6a676a217e7924d96cf73c6ba8d0c"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.13/rustyard-cli-v0.42.13-x86_64-apple-darwin.tar.gz"
      sha256 "34370f872f81ff3dbe54fecbed16bdca022b318ff08725c1d171ac5819933455"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.13/rustyard-cli-v0.42.13-aarch64-unknown-linux-static.tar.gz"
      sha256 "9818a6c6d170dd467c44225a755ad71cd85f97a8ddb96cde971f3d567516ae91"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.42.13/rustyard-cli-v0.42.13-x86_64-unknown-linux-static.tar.gz"
      sha256 "1658f06345edc75530fba1557dce3586058d6d1fdaa6942d6d3ac5d05e586684"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
