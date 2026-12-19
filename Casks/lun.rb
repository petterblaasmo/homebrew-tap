cask "lun" do
  arch intel: "-Intel"

  version "0.6.4"
  sha256 arm:   "2b959bf7ffbb127dd0e7b4fb0d33513c7f8bae63d4bf77741948c7eec4f5a66d",
         intel: "f1997e4d2dccf0dfa7ee18c1dd21509d3707b01cdc3c0abc6394aa3319cbcd05"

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
