cask "lun" do
  arch intel: "-Intel"

  version "0.7.2"
  sha256 arm:   "397ac9c6d40905dfdd6934a07c44e6ff900ea1e90c6f6802b192b200b278c413",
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
