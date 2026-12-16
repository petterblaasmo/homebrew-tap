cask "lun" do
  arch intel: "-Intel"

  version "0.5.3"
  sha256 arm:   "869cbf9676cde05e863a566ed0d5193f1f78d0f0d864820189272af4de42bfb1",
         intel: "ba1b7ce55a48bfacbccb738f5b43df6693f1154e0623f0a67f42a3bfa634a2c7"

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
