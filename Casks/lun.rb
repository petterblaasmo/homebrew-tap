cask "lun" do
  arch intel: "-Intel"

  version "0.3.5"
  sha256 arm:   "10eaf511ec544b46cf627ab794eff45471b1ea785b2a1f8bd3f81f037dd55c61",
         intel: "ee04d06535d628d7a1fb6a8f373ab197e666d1ec005b8d1736127d24368abf66"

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
