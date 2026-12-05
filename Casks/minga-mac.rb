# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3220"
  sha256 "cc9f6678e7964ecf08a56c3239d4c77f04fe243e48d3f588f623bcc25f71411a"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3220/Minga_0.1.0-dev.3220.dmg"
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
