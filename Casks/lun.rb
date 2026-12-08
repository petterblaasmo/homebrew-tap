cask "lun" do
  arch intel: "-Intel"

  version "0.4.2"
  sha256 arm:   "15bc3738ac7769e55ce075efadaed917d673cf57fa7f0aee2c2fde79dca08223",
         intel: "fd96d33c0349ac82d18986f1860e4b1878fb3cc57dfbb52e26b0bb78c24bd111"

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
