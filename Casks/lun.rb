cask "lun" do
  arch intel: "-Intel"

  version "0.1.12"
  sha256 arm:   "f776e965d016b6c271924f80dc4650485900195cc7510fa5b4f2e0fbc410aec0",
         intel: "c1e322aabaa60dbbe16dad1160503d43221a0563c9d4ebada49dd2c831a1647e"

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
