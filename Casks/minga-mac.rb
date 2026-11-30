# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta579"
  sha256 "0a87dab4de49fc79c296bfab5519a23a310151843596c80e01214e5ac2c8943b"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.579/Minga_0.1.0-dev.579.dmg"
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
