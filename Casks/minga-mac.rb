# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta483"
  sha256 "bd65c6ea47af41fd4d93d508e448693a2917718814b7b11e24fe29fa9519b65d"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.483/Minga_0.1.0-dev.483.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/jsmestad/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
