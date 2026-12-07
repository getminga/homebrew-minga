# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3438"
  sha256 "62b05101e7e52848dfb3d552a505750515e0990ab4f07cce8a210d300e394bc1"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3438/Minga_0.1.0-dev.3438.dmg"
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
