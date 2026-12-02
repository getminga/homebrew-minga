# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta672"
  sha256 "4feb8801a203bcdff35ba434717b569a1f9f0ce11cbdeb0ce872a2ac6de9f8ad"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.672/Minga_0.1.0-dev.672.dmg"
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
