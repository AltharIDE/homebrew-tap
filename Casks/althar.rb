cask "althar" do
  arch arm: "arm64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "b7eafbe6c0312aaa93439100bd36eca6cac7255afa4d4b568ef4717314f132b2",
         intel: "83791f53c958244f575153a8995e34055bf602a8442f9637c52ed88054e91487"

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
