cask "rustyard" do
  version "0.58.0"
  sha256 "25854bd045e12b7d7e8b8bb85fe9e933ef05c0d1c0426a3f3da135127669fab7"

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
