# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3554"
  sha256 "4d23a9062acd8de686a227729ca861a576a33296fd903a94c8a61bdd207b5c9e"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3554/Minga_0.1.0-dev.3554.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
