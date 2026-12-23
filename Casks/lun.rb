cask "lun" do
  arch intel: "-Intel"

  version "0.6.10"
  sha256 arm:   "9e9f58aca47264bd40f05e38bb7eed033ca1d6e6685c3ab575b8374dc61c8814",
         intel: "b1e944a676f05dcd3b65b8830deb08b84423b2853f48b8211a23f062b4564995"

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
