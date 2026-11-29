# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta545"
  sha256 "777a1552c87a2766a427ddab50e97ca5d081c0cdaa1c950174510181e6daaf47"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.545/Minga_0.1.0-dev.545.dmg"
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
