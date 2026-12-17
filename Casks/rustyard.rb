cask "rustyard" do
  version "0.4.2"
  sha256 "853bda335e97b4429c3309aa3f8e87400680adf161fa93d5241372677ebc8ea8"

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
