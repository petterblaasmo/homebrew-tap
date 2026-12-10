cask "lun" do
  arch intel: "-Intel"

  version "0.4.8"
  sha256 arm:   "62ae4e0d894a5f98aa66b3793ea8f75783a9d7e64818afd405b3373d782e9507",
         intel: "11b4425883c6575b7254cd34eeb41eb638cc853bc8a495ff6d131f99fcfd7da6"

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
