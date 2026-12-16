cask "lun" do
  arch intel: "-Intel"

  version "0.5.2"
  sha256 arm:   "f5bff97365a5fdebbcb25d1fbb2af8b96a27de5154174d0b3f5a1d0f06c7de1a",
         intel: "f5b027fcd4f67e7a329e38f6f30bbfc4791b3423388cfd020012a2e02eb41123"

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
