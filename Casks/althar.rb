cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.9.0"
  sha256 arm:   "02e7af8627c4bd799b377415102c36785ecce30f40fc547ad75f3fa9fa18f5a0",
         intel: "5701915a9c328b81d62f3bc0789d5f1aee4672048c11001b886e05ab1ddaa42e"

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
