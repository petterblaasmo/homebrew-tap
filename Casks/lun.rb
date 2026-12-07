cask "lun" do
  arch intel: "-Intel"

  version "0.4.0"
  sha256 arm:   "6c3b51d5562eb825446fce31684ed2563986d7f673307378e0b832ff3ef3f881",
         intel: "8faaebec38f259294b765c52cce26d1c53e4cbe54351d56a6ffb44002a60645c"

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
