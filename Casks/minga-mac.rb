# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3648"
  sha256 "9d6ebdcbee99fdeeb7dfe764a52a29cb851ae12dfef4c58073c0d39499783fc0"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3648/Minga_0.1.0-dev.3648.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
