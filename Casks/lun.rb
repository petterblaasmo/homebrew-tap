cask "lun" do
  arch intel: "-Intel"

  version "0.7.3"
  sha256 arm:   "5b1b7c772863fab9161b985e29b2f56c30175a6f3040e7f77785e7b3c3e3189e",
         intel: "b775c906e697ba81bc954bb3a487b405c74ed037a7fcdb8505cbbab81bedbbbe"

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
