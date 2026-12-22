cask "rustyard" do
  version "0.47.2"
  sha256 "beea0bb7d26d6af29093d2ef60176475e230360df98aacb65ef8f76af3edcf19"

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
