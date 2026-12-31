# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3666"
  sha256 "2f5ce5d3bf5b3537e8680bcfa4eff78a853e40a427731bb5ec99318089fcd641"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3666/Minga_0.1.0-dev.3666.dmg"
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
