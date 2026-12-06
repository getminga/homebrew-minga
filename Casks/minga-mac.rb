# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3360"
  sha256 "ce0011e93d6e0b3fed3be0739dba7222d379f5d9dd3eff8a00652bea75bbe87e"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3360/Minga_0.1.0-dev.3360.dmg"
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
