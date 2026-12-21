cask "lun" do
  arch intel: "-Intel"

  version "0.6.6"
  sha256 arm:   "b4cf45a107d4ab4e8837832ec37bc57abe452ad56eb43bda11f9b624d40c90f2",
         intel: "2afeede9eed4ff60a891c971c05b83c176408160e2772f521b53e39720e2290b"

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
