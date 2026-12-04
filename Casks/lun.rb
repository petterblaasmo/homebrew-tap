cask "lun" do
  arch intel: "-Intel"

  version "0.3.1"
  sha256 arm:   "c58c03ed8416b5a991e52d56ce47892695450c521f1d5307c40667c5965e3e9b",
         intel: "1f0301c175e31589f53658ce4e147a6d1212a821a81379e861fde3c29e3ac196"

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
