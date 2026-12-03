# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3181"
  sha256 "1b4325aa476fbf7389b6c43e06e953fa1a81a11fba39280ac35906b2ba5cc197"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3181/Minga_0.1.0-dev.3181.dmg"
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
