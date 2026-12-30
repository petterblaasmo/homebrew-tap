cask "lun" do
  arch intel: "-Intel"

  version "0.7.4"
  sha256 arm:   "5d751000431b7ac2cae637959b12eeb6dea6e97b40b88d8e1e7baf95747b92ac",
         intel: "3fe19c4487f00e9c9de51ec0ed248b3f0c545a56f7d54ee287ee4e7a9e5179d1"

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
