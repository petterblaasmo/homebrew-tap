cask "lun" do
  arch intel: "-Intel"

  version "0.4.5"
  sha256 arm:   "a83a325515f3641f62ad1519088a4c82014264eff8d361abc3353af330c58cde",
         intel: "f6a598fea0604e36c0c7848d32e38ce6e99eeb4662791daad4e39c5ea40f01cf"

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
