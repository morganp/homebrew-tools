cask "herdr-app-browser" do
  version "0.1.20-browser.2"
  sha256 "703342a0d7c957828fb9b0bfb58431ccc0fe010be09226f04d5b136bdb13631a"

  url "https://github.com/morganp/herdr-app/releases/download/v#{version}/Herdr-browser-#{version}-arm64.zip"
  name "Herdr (browser panes)"
  desc "Herdr desktop app fork with web page panes and remote files"
  homepage "https://github.com/morganp/herdr-app/tree/feature/webkit-pane"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-browser\.\d+)$/i)
    strategy :github_releases
  end

  conflicts_with cask: "herdr-app"
  depends_on arch: :arm64
  depends_on :macos

  app "Herdr.app"
  binary "#{appdir}/Herdr.app/Contents/MacOS/Herdr", target: "herdr-app"

  # Signed ad hoc, not notarized: clear the download quarantine so macOS opens it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Herdr.app"]
  end

  zap trash: [
    "~/.config/herdr-app",
    "~/Library/Preferences/dev.herdr.app.plist",
  ]

  caveats <<~EOS
    This is a personal fork of Herdr built with browser panes (macOS WebKit) and remote files.
    It does not update itself; use `brew upgrade --cask herdr-app-browser`.
    It is signed ad hoc, not notarized.
  EOS
end
