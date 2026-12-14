cask "lun" do
  arch intel: "-Intel"

  version "0.5.0"
  sha256 arm:   "ff6ebb6312d44dbf426bd2c8546ad45f25dc042597828079d528d6176c9ca969",
         intel: "a78fd7823171fb8b9889afc1e6b6e6ce720770967066387cf3bd835cf4818a3b"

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
