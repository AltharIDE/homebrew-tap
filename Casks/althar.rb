cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.13.0"
  sha256 arm:   "45f33dd6de637daa7ac7165d6a8a6207dacedff92fd0560ec18e1df507f0003c",
         intel: "8efa97f6be9c162a5dd9de9f89753ad374090c2ab74be70953b4cf5ff3c36890"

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
