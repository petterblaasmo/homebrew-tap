cask "lun" do
  arch intel: "-Intel"

  version "0.6.5"
  sha256 arm:   "0329bda511af6588c521796b59014d4ba2aa42defa910ba48830f1dafd11da1b",
         intel: "89f24f9f74afcd5f2df566c0926f50c9c381f17ba380b2912afc4743b128a0c2"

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
