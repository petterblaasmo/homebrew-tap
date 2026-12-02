cask "lun" do
  arch intel: "-Intel"

  version "0.1.10"
  sha256 arm:   "6857013a4505476b809baa0c91f082c26c474c5c2e917cce244e5d05640bb70a",
         intel: "cb2ee8bdd3bb6b5aa5268ccd81338124d090181ee1c524dba3d7ceacb46a3fa4"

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
