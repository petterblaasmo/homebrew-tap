cask "lun" do
  arch intel: "-Intel"

  version "0.1.4"
  sha256 arm:   "a7438d7f9d9a40135ef357162faf39068b0408610c81ed7cb5452ae4ecee6b7d",
         intel: "d3bb6fe0687886901257dabafa0050767ac2571d4dcfbe3423dbf513518e09c9"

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
