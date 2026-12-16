cask "lun" do
  arch intel: "-Intel"

  version "0.6.0"
  sha256 arm:   "8ecbddd9e86eaa805ae48da64a3077794e0a50dc31e90836063e21034b7e442e",
         intel: "2161146b79b11be1ab89e24f3b1e9ce655af5a552297cdcf882951fa1c9b5ddc"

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
