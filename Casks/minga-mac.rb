# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3430"
  sha256 "3bf0155f3dc50f5348ca3fdf14f674bfac095a29f04bdaf0f694fd08fd08b53e"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3430/Minga_0.1.0-dev.3430.dmg"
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
