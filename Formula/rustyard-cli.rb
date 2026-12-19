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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.5/rustyard-cli-v0.30.5-aarch64-apple-darwin.tar.gz"
      sha256 "6556b6f95cb3d885db442290ac62a25173ae1f8fc830cd493469269ce5a2fdda"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.5/rustyard-cli-v0.30.5-x86_64-apple-darwin.tar.gz"
      sha256 "637d8d0a53c1b017b0740e64adb7dc45d3fea8e02b11774d4b604b55b3836e7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.5/rustyard-cli-v0.30.5-aarch64-unknown-linux-static.tar.gz"
      sha256 "a1a4022a56db65a47b32229ae71dc14560c4e16370c40aa976c7ae3596c91b68"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.5/rustyard-cli-v0.30.5-x86_64-unknown-linux-static.tar.gz"
      sha256 "2104f6712c9535f15fe499831a0b0a54171eead4efcba427a83c93ef8cd9024d"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
