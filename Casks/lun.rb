cask "lun" do
  arch intel: "-Intel"

  version "0.2.0"
  sha256 arm:   "e53ee0f65ee9bb4e29a3a63ff671d410b5c3f41c131a5786a6aa890c0bec4dfc",
         intel: "14f3088b34c9d4960eb0f2838682a43909c5b3398bf37393bdfd3aed51a4ff73"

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
