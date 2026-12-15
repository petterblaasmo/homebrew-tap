cask "lun" do
  arch intel: "-Intel"

  version "0.5.1"
  sha256 arm:   "6201a67b9451c603768bedb7a5b6ec9ae23dbd58d070e217928a3807c35dc42c",
         intel: "cd07bce9b36734488d6394a6ac887630622a71d3e5ade782d6c4c4eb9793bc34"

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
