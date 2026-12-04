cask "lun" do
  arch intel: "-Intel"

  version "0.3.0"
  sha256 arm:   "94ebad8a48cf54367f004278ee70f9140a6be80d1d75682d973f4f62ed84b557",
         intel: "b3dab907eb370f9164c25743805ef7419088c6a9f94b29f55aca6ca031aea8e2"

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
