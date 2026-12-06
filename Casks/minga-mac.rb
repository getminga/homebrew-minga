# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3338"
  sha256 "26cc78d080af7d45dc32465fa7827f268d4e9155903114d71d3a914142c06279"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3338/Minga_0.1.0-dev.3338.dmg"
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
