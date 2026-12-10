cask "lun" do
  arch intel: "-Intel"

  version "0.4.7"
  sha256 arm:   "a01ad2cb003847139925e1e7f82a707f9546f7bf6c1f10438abf83b12c775839",
         intel: "4470b79460b8c704170b226a2a5c7c5e5cce848cb0475ce9d605208cd6787758"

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
