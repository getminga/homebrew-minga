# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3598"
  sha256 "ea4231cdd83a6e48f42a4dcd0c504afab1247dd74eb5a929a7a1a10f8d9b9555"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3598/Minga_0.1.0-dev.3598.dmg"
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
