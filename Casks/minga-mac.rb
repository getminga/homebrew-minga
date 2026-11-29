# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta538"
  sha256 "1d463a5d8fbc91a551e1d827e26ca6f58a316896b2c37ec64255c07ccf56bd73"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.538/Minga_0.1.0-dev.538.dmg"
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
