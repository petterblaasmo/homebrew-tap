cask "lun" do
  arch intel: "-Intel"

  version "0.3.11"
  sha256 arm:   "a5398dc27003e86c1837c14dd51888f51d235963fe251f84b1aa079d87c97d79",
         intel: "3377d8d6056d40c49f11f15191ae0c159304cd65fce2ec5d24943293aa3a4d51"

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
