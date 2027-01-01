cask "lun" do
  arch intel: "-Intel"

  version "0.7.6"
  sha256 arm:   "9958c1079a011234138952cbb46d37a052c3dfc42417c685a22312a4ee504421",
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
