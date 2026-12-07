# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3442"
  sha256 "be0aee52bfd913fcd721c2faf8f78355130d69182e228d88334bd07d96a96407"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3442/Minga_0.1.0-dev.3442.dmg"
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
