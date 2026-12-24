cask "lun" do
  arch intel: "-Intel"

  version "0.6.11"
  sha256 arm:   "1493654dceff1213af848d4182a651a4d9a8856c1f6422e155740b01c348cda1",
         intel: "b109cee03a0a9cdf2c99d1d7193542a9c65a1741c38064eb56cc97be8148d796"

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
