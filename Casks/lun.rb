cask "lun" do
  arch intel: "-Intel"

  version "0.4.10"
  sha256 arm:   "d0512a123782cb3914fd0f1539e1aa65af4ecdfa0063b4b9acf5ab5b80dd4a3e",
         intel: "bd20548c339b785ea6066ed1aaa1f49be72d366aed94fa007f79bf8d081590f9"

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
