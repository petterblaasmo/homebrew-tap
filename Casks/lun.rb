cask "lun" do
  arch intel: "-Intel"

  version "0.6.8"
  sha256 arm:   "645b16672e2a5524ac059f103545312033afaf211caeb3674a1ed375494dc624",
         intel: "9b8dbdcc40b322ca37967fd2a7671148e81ea8dd2c2d092c7ccefca9daaa50f0"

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
