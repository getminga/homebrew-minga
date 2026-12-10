# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3523"
  sha256 "d07186cd539286a775d0d1dba98dfb23bb48143207886918035aa29b30cec3a1"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3523/Minga_0.1.0-dev.3523.dmg"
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
