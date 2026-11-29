# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta534"
  sha256 "5707b97a88aa18b918f9f478c756333c0833578869587922f35ac5e2c95e06e6"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.534/Minga_0.1.0-dev.534.dmg"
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
