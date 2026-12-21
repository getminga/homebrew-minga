# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3612"
  sha256 "46e4a0d6a821cff0bded32f51da6a1f3f282266b3f9d284648053f5b0686e4a4"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3612/Minga_0.1.0-dev.3612.dmg"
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
