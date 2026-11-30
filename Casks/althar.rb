cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "73cf0c6b53a82bb5c50f723523c2f7c96dfe58e62fce58c6825e709d3f83ec86",
         intel: "a7aac36f5b0d817ddc2f75bf86ef11ede828a3292ed93cfebd1bc259ae51a14d"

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
