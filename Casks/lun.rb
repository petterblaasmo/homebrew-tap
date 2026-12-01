cask "lun" do
  arch intel: "-Intel"

  version "0.1.8"
  sha256 arm:   "5755241b68dfaed5dbce8dd6f1a9afbf34f89d39adf56be2df1b6856b69b84aa",
         intel: "e980a2473ff92760160145ffa347947c52eadc163b305092907d627c57fa1f49"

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
