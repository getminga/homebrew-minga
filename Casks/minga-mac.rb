# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta489"
  sha256 "e9fdbbcb3c0ac9330f1f1eea3cc97d24bf7e97363e07130af3f2e68d377ca62c"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.489/Minga_0.1.0-dev.489.dmg"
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
