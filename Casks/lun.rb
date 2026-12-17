cask "lun" do
  arch intel: "-Intel"

  version "0.6.1"
  sha256 arm:   "eca16c347895493f0d8e3ebbd4078c8f8c6a065c1d3bf270a317d83dc36400da",
         intel: "ae3eb9f6463b8fd4704f8ac6404dfa204f84bc56afffe4a81770b9883ed085bb"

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
