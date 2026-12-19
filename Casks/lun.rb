cask "lun" do
  arch intel: "-Intel"

  version "0.6.3"
  sha256 arm:   "06aa56879ab040b9d72f39a317b837c8d249476e18b5286e524647b99e573584",
         intel: "093f1480588dac0acb9dd32ed4c5042dab1780ca12e27c104c01c8b3de5fc721"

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
