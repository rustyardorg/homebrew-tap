cask "rustyard" do
  version "0.16.0"
  sha256 "bcc1dcbfd0f5f1a979c735ade256aec27623825a19b6d29abcd44e6bd8cf290b"

  url "https://github.com/rustyardorg/rustyard/releases/download/v#{version}/Rustyard-v#{version}-macos-universal.zip"
  name "Rustyard"
  desc "App store for applications written in Rust"
  homepage "https://github.com/rustyardorg/rustyard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Rustyard.app"
  binary "#{appdir}/Rustyard.app/Contents/MacOS/rustyard"

  uninstall quit: "io.github.rustyardorg.rustyard"

  # Only the cache. ~/Library/Application Support/rustyard holds the
  # applications Rustyard installed, so it is left alone.
  zap trash: "~/Library/Caches/rustyard"
end
