# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3650"
  sha256 "82e5661e6b8e17aa3e9a2cbc701f6d7f12a8c437a0c1b88ed002bb80cceeab27"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3650/Minga_0.1.0-dev.3650.dmg"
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
