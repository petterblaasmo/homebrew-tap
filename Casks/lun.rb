cask "lun" do
  arch intel: "-Intel"

  version "0.7.1"
  sha256 arm:   "c2bc6eab4ef6a0ccfbf8b56a38ee5a30ee01aab43058ecb5bdada1edd25305a9",
         intel: "b775c906e697ba81bc954bb3a487b405c74ed037a7fcdb8505cbbab81bedbbbe"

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
