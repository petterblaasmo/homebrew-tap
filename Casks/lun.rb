cask "lun" do
  arch intel: "-Intel"

  version "0.6.9"
  sha256 arm:   "fad5c8b35e2acad9b1db6fcdd0da330f6f7396aeb611c511611c5eafa2f22942",
         intel: "c71fc46a98aa378cdf74394bec113f1bb549197c865f8d9255686c69c77f8871"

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
