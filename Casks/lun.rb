cask "lun" do
  arch intel: "-Intel"

  version "0.4.6"
  sha256 arm:   "8318fe9690148d55252f9366cdbb4400642c6774a2553dbda84d888dd6cd0f16",
         intel: "5f9bde186e89afd6c803e1c2623255a5d402ecae388de3580f6c390a9b076ea0"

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
