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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.54.0/rustyard-cli-v0.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "b5fec397fef74f2e88ffaff82c0c56b94212ced3c5ba043db71737b8a3827191"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.54.0/rustyard-cli-v0.54.0-x86_64-apple-darwin.tar.gz"
      sha256 "8d6a137701b6fc9253e67fd5067c39f22a8063e9626fdef37a60a1c5958bc309"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.54.0/rustyard-cli-v0.54.0-aarch64-unknown-linux-static.tar.gz"
      sha256 "2a6fdda0e4b8cad799faed572919f09a2ccd2ff0c81ef7e732fc4bbce04e9bcd"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.54.0/rustyard-cli-v0.54.0-x86_64-unknown-linux-static.tar.gz"
      sha256 "b93b8caf00b192982a0355bffc8e4c4ffbe2360b954df0a77bea3868be56a2cc"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
