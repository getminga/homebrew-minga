# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3383"
  sha256 "4d6d796d34d6a82dbb90d1437392ee75c662ed08728a61a51a79aaa1e3d682d4"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3383/Minga_0.1.0-dev.3383.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
