# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta491"
  sha256 "d53ea8eedcc055ca65cc14fdb3dea580e71002aec9c2def51ded4d3e05981534"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.491/Minga_0.1.0-dev.491.dmg"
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
