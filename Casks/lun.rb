cask "lun" do
  arch intel: "-Intel"

  version "0.3.2"
  sha256 arm:   "5c0a653869c05a1850b83246a152ab1e67f882518f1797ab0ce615e27199005e",
         intel: "5ba6d63ad0655f1bc46bbeb2670d124b068fbf12033b44a1a98fcf0360738895"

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
