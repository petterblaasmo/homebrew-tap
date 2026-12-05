cask "lun" do
  arch intel: "-Intel"

  version "0.3.3"
  sha256 arm:   "9cab8d1fbda5132e97da6a01600d69509e34d21547e45275f840ed97350411db",
         intel: "67d8c54f7dbaf3ea17bc5a04f401b2a34b9985abdffbcf4bcd5543bc142c09df"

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
