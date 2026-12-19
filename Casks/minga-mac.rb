# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3603"
  sha256 "1997deabcd1b63306875d96d04a6652239841beb317f634645dd47b4b8bca26f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3603/Minga_0.1.0-dev.3603.dmg"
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
