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
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.3/rustyard-cli-v0.52.3-aarch64-apple-darwin.tar.gz"
      sha256 "8a4891a7626c439b85585bc327cec8d3fbcd18e4608021282446beb13d556e3e"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.3/rustyard-cli-v0.52.3-x86_64-apple-darwin.tar.gz"
      sha256 "68faf4289dc818451e26818bc03697f47a452c4158f388f1ad44d15cc8964828"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.3/rustyard-cli-v0.52.3-aarch64-unknown-linux-static.tar.gz"
      sha256 "0adc376da51d124f338b0d19d4ccd7e286704e7cea86b0a24d2714431a5feef5"
    end
    on_intel do
      url "https://github.com/rustyardorg/rustyard/releases/download/v0.52.3/rustyard-cli-v0.52.3-x86_64-unknown-linux-static.tar.gz"
      sha256 "0a4dec99d1d3d09e31996371ed72143f6d09c05e8f8118291c908bf6af74f414"
    end
  end

  def install
    bin.install "rustyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyard --version")
  end
end
