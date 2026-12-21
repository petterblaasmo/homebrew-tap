cask "lun" do
  arch intel: "-Intel"

  version "0.6.7"
  sha256 arm:   "10a1cde2f006882e8a646b0afd0b7e86591436243aed65879e7374d32d63777f",
         intel: "0c84723cbaf4b6490cf78688f7b546a65fcf2167f558ef6950655fe4e1dc5942"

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
