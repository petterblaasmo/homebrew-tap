cask "lun" do
  arch intel: "-Intel"

  version "0.6.13"
  sha256 arm:   "5e6920ca51034f69d045f94028046b4ff1b0b437ace97203a86679326be81021",
         intel: "33abfd3db75a80dfbd8912967444a119b805f239088042bae5b7e44ded9f7b6e"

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
