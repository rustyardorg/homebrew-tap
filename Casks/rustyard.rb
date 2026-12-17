cask "rustyard" do
  version "0.3.4"
  sha256 "3c700caf1507c17713b0c0b64400bf63c8554d7ccad3565b42f1062e65b07433"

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
