cask "lun" do
  arch intel: "-Intel"

  version "0.7.5"
  sha256 arm:   "4c57dffc3bf40982c378ba49719b5953fec2f5f1fc85e5f4a9c7181cb166d449",
         intel: "3207ac9c95ef8073cbf37ce70947b6825b74897d2c4a86d4ae25976d2c530ea6"

  url "https://github.com/petterblaasmo/lun/releases/download/v#{version}/Lun#{arch}.dmg"
  name "Lun"
  desc "Small, fast, quiet web browser built on WebKit"
  homepage "https://lunbrowser.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Lun.app"

  zap trash: [
    "~/Library/Application Support/Lun",
    "~/Library/Caches/com.lunbrowser.lun",
    "~/Library/HTTPStorages/com.lunbrowser.lun",
    "~/Library/Preferences/com.lunbrowser.lun.plist",
    "~/Library/WebKit/com.lunbrowser.lun",
  ]
end
