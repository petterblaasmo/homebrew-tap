cask "lun" do
  arch intel: "-Intel"

  version "0.6.12"
  sha256 arm:   "b0e2659e05ea0b3ce374add8440d3a519113fef3043be568532a2496a6f1d901",
         intel: "06d8f25a2d164419a535c002b26e1c68e7702204ef371ef809d9f21f3ce78e7e"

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
