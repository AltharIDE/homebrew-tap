cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.13.1"
  sha256 arm:   "528c82678c8dc45a8c41a008b2909b3fbd99cf1759d03fecc885d9f482de256f",
         intel: "298230cf85eadbe2833ba01e979651be53746b36df894ac78cee0fa1960d9923"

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
