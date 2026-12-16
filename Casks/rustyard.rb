cask "rustyard" do
  version "0.3.2"
  sha256 "d2832067c55883ce5e1a7f2eeb8bcbcf3ecc2e411f099845f6c7a34ae434e1ad"

  url "https://github.com/rustyardorg/rustyard/releases/download/v#{version}/Rustyard-v#{version}-macos-universal.zip"
  name "Rustyard"
  desc "App store for applications written in Rust"
  homepage "https://github.com/rustyardorg/rustyard"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "Rustyard.app"
  binary "#{appdir}/Rustyard.app/Contents/MacOS/rustyard"

  # Ad-hoc signed, not notarized: clear quarantine so Gatekeeper lets it open.
  postflight_steps do
    if_path_exists "{{appdir}}/Rustyard.app" do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Rustyard.app"]
    end
  end

  uninstall quit: "io.github.rustyardorg.rustyard"

  # Only the cache. ~/Library/Application Support/rustyard holds the
  # applications Rustyard installed, so it is left alone.
  zap trash: "~/Library/Caches/rustyard"
end
