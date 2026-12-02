cask "lun" do
  arch intel: "-Intel"

  version "0.1.9"
  sha256 arm:   "d748f2ae0c375c7b5632525563c6607394c0a5b51174271329aacbaac2780945",
         intel: "30673a56fd84ac24ed0193235b0a05d50f4af1a8860e28f515fd0ef971c675d9"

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
