cask "lun" do
  arch intel: "-Intel"

  version "0.6.2"
  sha256 arm:   "999b895c1113b53807a22ac9a2597224e9b501a244defa6b743922bdbb4c9120",
         intel: "49bae7e63687b54c286efb35803c68f1d184424f74a09d44fa27172e9cd9cf44"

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
