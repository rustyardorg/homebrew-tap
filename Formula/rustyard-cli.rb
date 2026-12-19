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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.0/rustyard-cli-v0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "46a7c963989ac5fe2c6a8aabc525f59a1504fd8e842da18260f9bbe73236dedb"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.0/rustyard-cli-v0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "a01880d9330657adf6293a031aae303a871965152b2e3cb81e2f267a92ff0847"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.0/rustyard-cli-v0.30.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "cc3d1d73bddea0c2e69516f3dc9b67df9671dcf09fa3fed9c5fbd170e2e0fa90"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.30.0/rustyard-cli-v0.30.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "9e97cde672ae1a2b3784cf349726a1744edf2e240f061e88fed827bf93a91a04"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
