cask "lun" do
  arch intel: "-Intel"

  version "0.2.1"
  sha256 arm:   "2ce185342f240993740596625fb467567e6e8d0c9bfe4a8248909eaa05a2dcb3",
         intel: "e8aac027beb05f29d3642563bd2c78254cd031358200007f94a475235b72cb64"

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
