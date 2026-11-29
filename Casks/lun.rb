cask "lun" do
  arch intel: "-Intel"

  version "0.1.5"
  sha256 arm:   "62e48c1341fed78b991260c5de5ee887db76fa9e559d9284288fbab8994be7f7",
         intel: "37be8c6d4164c09bb3342f465412500f0b3eb4d38116a1a77953e8d4f463cac3"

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
