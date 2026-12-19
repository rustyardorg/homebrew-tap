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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.9/rustyard-cli-v0.38.9-aarch64-apple-darwin.tar.gz"
      sha256 "c5c464238ef0167ad42e346aca7e1f4c1300e8b93aff473d10a7430835979fb3"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.9/rustyard-cli-v0.38.9-x86_64-apple-darwin.tar.gz"
      sha256 "2e4850e7f08b8afc9ecf2e90bf570f0bd41fc0d007f6ac7bb948c905a1e0a92e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.9/rustyard-cli-v0.38.9-aarch64-unknown-linux-static.tar.gz"
      sha256 "522ee0d28f8b589c6fef6a0893eb52576ca293e45307c6c299fad479f3876cb1"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.38.9/rustyard-cli-v0.38.9-x86_64-unknown-linux-static.tar.gz"
      sha256 "b58f2ef10e4ae00881914e82c0dd6417ea140201733f26a4ec30e22dbf181fa4"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
