cask "lun" do
  arch intel: "-Intel"

  version "0.6.14"
  sha256 arm:   "f94365a2968b09be6e6d50106a705fdf82212b62e3806aebb0f9abc2d45fe4a2",
         intel: "274644a5d53a5f406c7aac55f94336701c30679f28549eeb52b5edce374e8a60"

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
