cask "lun" do
  arch intel: "-Intel"

  version "0.4.9"
  sha256 arm:   "6bbb98045adf65acf9f86f3bd751f8c9cece364af7598b54e739141b90ba52e8",
         intel: "3af3838e8aac85dd0fbed2832c0f6ca915e44ee833d66d32de2567739128ca80"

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
