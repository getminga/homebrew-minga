# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3303"
  sha256 "d236f29ce8fe17270d197bac340eaadb3357899942060e686157c04be27903aa"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3303/Minga_0.1.0-dev.3303.dmg"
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
