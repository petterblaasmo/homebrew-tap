cask "lun" do
  arch intel: "-Intel"

  version "0.4.11"
  sha256 arm:   "d965fa47301e75f2baa728493a8c6e6a9be4b9c322cf676cdf1b75d06b7a574e",
         intel: "a3cb70359c41e09db587da4fb7715c8bbb21ac22f74107438f5e93cce7d863e9"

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
