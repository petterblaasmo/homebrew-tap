cask "lun" do
  arch intel: "-Intel"

  version "0.4.4"
  sha256 arm:   "6a0f9eee0e61c2c203d6dd8abd115736f34fac824b34da653939a80804ad479d",
         intel: "d216c7a361ffea3cb789aab9a5ed1bce106c54be009aa4e4e73042366eed6091"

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
