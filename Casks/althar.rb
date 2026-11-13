cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "e338db224b4f5f9dcc4e0fd5c148f8d83e073de12e2361b7723ccd8a064514e0",
         intel: "d9316f17f0bedf90ecd1606b74ea2608be67b98d23f427fb8b40cd8deb86cc18"

  url "https://github.com/AltharIDE/althar/releases/download/v#{version}/Althar-#{version}-#{arch}.dmg"
  name "Althar"
  desc "Desktop app for running a software project with AI coding agents"
  homepage "https://althar.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Althar.app"

  zap trash: [
    "~/Library/Application Support/@althar",
    "~/Library/Application Support/Althar",
    "~/Library/Caches/althar-updater",
    "~/Library/Caches/dev.althar.app",
    "~/Library/HTTPStorages/dev.althar.app",
    "~/Library/Logs/Althar",
    "~/Library/Preferences/dev.althar.app.plist",
  ]
end
