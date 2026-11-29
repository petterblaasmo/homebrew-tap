#!/usr/bin/env python3
"""Writes Casks/lun.rb for a Lun release.

    python3 scripts/cask.py VERSION ARM_SHA256 [INTEL_SHA256]

From 0.1.4 a release carries Lun-Intel.dmg beside Lun.dmg; with its sha256
the cask offers each Mac its own download. Without it, Apple silicon only,
as releases up to 0.1.3 were.
"""
import sys
from pathlib import Path

version, arm = sys.argv[1], sys.argv[2]
intel = sys.argv[3] if len(sys.argv) > 3 else None

if intel:
    head = f'''  arch intel: "-Intel"

  version "{version}"
  sha256 arm:   "{arm}",
         intel: "{intel}"

  url "https://github.com/petterblaasmo/lun/releases/download/v#{{version}}/Lun#{{arch}}.dmg"'''
    needs = '''  depends_on macos: :sonoma'''
else:
    head = f'''  version "{version}"
  sha256 "{arm}"

  url "https://github.com/petterblaasmo/lun/releases/download/v#{{version}}/Lun.dmg"'''
    needs = '''  depends_on arch: :arm64
  depends_on macos: :sonoma'''

Path("Casks/lun.rb").write_text(f'''cask "lun" do
{head}
  name "Lun"
  desc "Small, fast, quiet web browser built on WebKit"
  homepage "https://lunbrowser.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
{needs}

  app "Lun.app"

  zap trash: [
    "~/Library/Application Support/Lun",
    "~/Library/Caches/com.lunbrowser.lun",
    "~/Library/HTTPStorages/com.lunbrowser.lun",
    "~/Library/Preferences/com.lunbrowser.lun.plist",
    "~/Library/WebKit/com.lunbrowser.lun",
  ]
end
''')
