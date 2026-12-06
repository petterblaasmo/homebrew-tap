cask "lun" do
  arch intel: "-Intel"

  version "0.3.8"
  sha256 arm:   "24eeaf29755abff9ea50cfdb55531205e3e2ada6cb7530fde68a4e5eb33d51b7",
         intel: "d0396cd9d46c8ffebdc82ccf57b825591b7594ebe4f6740696ff5d96330750e3"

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
