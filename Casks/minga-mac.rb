# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3376"
  sha256 "bfa3e23ff1390cc1d61790b9f4dce5df111b5e95f9fdd3cc6a294c89312ae165"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3376/Minga_0.1.0-dev.3376.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
