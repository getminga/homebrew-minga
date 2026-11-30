# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta577"
  sha256 "c0a266938bd0741455cce9d076896d34aa8a56b02a70df4077f14314e7318753"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.577/Minga_0.1.0-dev.577.dmg"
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
