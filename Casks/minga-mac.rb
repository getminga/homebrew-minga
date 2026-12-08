# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3453"
  sha256 "e1280e3e4adf676d1fb78c9519fc3f7fb56c11469c50a2d32dec2a0fd49fcd46"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3453/Minga_0.1.0-dev.3453.dmg"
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
