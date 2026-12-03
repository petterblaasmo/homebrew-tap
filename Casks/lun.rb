cask "lun" do
  arch intel: "-Intel"

  version "0.1.13"
  sha256 arm:   "1e133f466b998f35c33539b0841180307527fd371a5ae12b68224e7a4f84eb5b",
         intel: "87e27e2b4ced7922e809485c9d9797091eee4d6df52093f069f1d4d16617bc4a"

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
