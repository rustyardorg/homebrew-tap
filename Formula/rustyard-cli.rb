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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.2/rustyard-cli-v0.53.2-aarch64-apple-darwin.tar.gz"
      sha256 "1a1a08bc9b514ae93bd1457e80b82dc4bb7bb8a7a5a3c0e49d52633d5c800974"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.2/rustyard-cli-v0.53.2-x86_64-apple-darwin.tar.gz"
      sha256 "5441e76dcd716e5de265c2d658c16ca2a1b3368829c87d043bbffed95eb3636d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.2/rustyard-cli-v0.53.2-aarch64-unknown-linux-static.tar.gz"
      sha256 "7e7aa76c2d9faf10b55130cdca7f2e481890c62773b3d3365ce6ede6eebcd841"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.53.2/rustyard-cli-v0.53.2-x86_64-unknown-linux-static.tar.gz"
      sha256 "a0fd788da087b9e4df9dbce2d93e3d6027905650a1891aa27ce698043a8933fe"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
