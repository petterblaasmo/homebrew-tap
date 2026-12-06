cask "lun" do
  arch intel: "-Intel"

  version "0.3.7"
  sha256 arm:   "1719cb10a406bfce0be6befd7ebf7a4b00d003aa986ecc3c914c64b1ca729fd8",
         intel: "d05c7253e16e8742e31fe077086b2bf21a7737b951e79523952ce84c475cd744"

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
