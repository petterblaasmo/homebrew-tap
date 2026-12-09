cask "lun" do
  arch intel: "-Intel"

  version "0.4.3"
  sha256 arm:   "fb2ac5afb6b8763f23e38c7b9d4b6256ff1ab6f4473e96454890925542ba9cf3",
         intel: "b5f8c8efa59fbf033a9e31c87e6faacbe9694eb5eb5f958276533ffa0902872d"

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
