cask "lun" do
  arch intel: "-Intel"

  version "0.1.11"
  sha256 arm:   "7d1b42edd415fa242e506104b8d364fb571ab6ae54855140f741fb6aa1055760",
         intel: "8a899127e10d2fff7b380ded4ea04d2c64991d3fd035a5e3bd7638a1fd623765"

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
