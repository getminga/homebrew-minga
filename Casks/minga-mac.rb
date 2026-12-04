# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3209"
  sha256 "9d2ca4808dd16e1f5a4ab39804619fa8b0c131675b1d791d9c9c2a9575518192"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3209/Minga_0.1.0-dev.3209.dmg"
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
