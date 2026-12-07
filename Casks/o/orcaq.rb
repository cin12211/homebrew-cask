cask "orcaq" do
  arch arm: "-arm64"

  version "1.1.19"
  sha256 arm:   "af26bd86a793b01ed992850a2241dd363cd0b5d69c091515ca404c695735ea61",
         intel: "e7b80296f235f13fdd24cf18b8468e7439886ac4ebecb0a2019a4edd0f9547c5"

  url "https://github.com/cin12211/orca-q/releases/download/v#{version}/orcaq-#{version}#{arch}.dmg",
      verified: "github.com/cin12211/orca-q/"
  name "OrcaQ"
  desc "Open-source database editor"
  homepage "https://orca-q.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "orcaq.app"

  zap trash: [
    "~/Library/Application Support/orcaq",
    "~/Library/Caches/com.cinny.orcaq",
    "~/Library/Caches/com.cinny.orcaq.ShipIt",
    "~/Library/Caches/orcaq-updater",
    "~/Library/HTTPStorages/com.cinny.orcaq",
    "~/Library/Logs/orcaq",
    "~/Library/Preferences/com.cinny.orcaq.plist",
    "~/Library/Saved Application State/com.cinny.orcaq.savedState",
    "~/Library/WebKit/com.cinny.orcaq",
  ]
end
