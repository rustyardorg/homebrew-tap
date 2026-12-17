cask "rustyard" do
  version "0.4.0"
  sha256 "10a05185d4173353703b754367e6dca3bdb355c3cd54c8ecd281e8ec60ff3d0f"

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
