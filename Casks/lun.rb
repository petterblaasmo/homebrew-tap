cask "lun" do
  arch intel: "-Intel"

  version "0.3.9"
  sha256 arm:   "a7488513fa436ae92931cd7cfdc65e9441bfba11fc2716ff7c17c3e81292bb98",
         intel: "36f989caa3c131df93860c642dd38b0d36f5bb121065e489254eda4bdf60fad5"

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
