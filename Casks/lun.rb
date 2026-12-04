cask "lun" do
  arch intel: "-Intel"

  version "0.2.2"
  sha256 arm:   "8a6f63c3a76aa2b1eac25c7441e52f41184394fd2f1607ef68f4dd5412493f95",
         intel: "59260fac84b7a7c0b0e12c749007913af9a450e5836f280df461785c65e3113c"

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
