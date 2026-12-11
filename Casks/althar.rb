cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.12.1"
  sha256 arm:   "e230fbd8e0fd35b8fa6ba9d5bd80a61ae03f6dde90cf39850c2d24f54994ed19",
         intel: "66bfdec855dd53755283a300f0eb01b6d4975fd78f3024d121efa580d7955f3e"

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
