cask "herdr-app-browser" do
  version "0.1.20-browser.10"
  sha256 "e52542ef460e79142d02e0ca1aaf21fa54182af806ff3fde25d0d99d56f3a279"

  url "https://github.com/morganp/herdr-app/releases/download/v#{version}/Herdr-browser-#{version}-arm64.zip"
  name "Herdr (browser panes)"
  desc "Herdr desktop app fork with web page panes and remote files"
  homepage "https://github.com/morganp/herdr-app/tree/main"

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
