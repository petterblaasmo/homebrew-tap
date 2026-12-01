cask "lun" do
  arch intel: "-Intel"

  version "0.1.7"
  sha256 arm:   "dea2e583875074dbe7dc7a5348b0e95074f09a1184cc2381e4b0da44ce4f4cfa",
         intel: "a22be5893f90a5beddb965f6ea1361a4f62396dc524de740559c0ff3653033e0"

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
