cask "lun" do
  arch intel: "-Intel"

  version "0.3.10"
  sha256 arm:   "d5acac4e7f5b602de167bee3e18188b3dd71e71c1922d22d051949cb97587177",
         intel: "c99ff5c27b1bc23396f04f731f22669c30dcbababe2d8f47f9fc4982078353b1"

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
