# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3672"
  sha256 "19f5ec7b618f37d6c11302b46a034e5339f7b73ada0f7eabcf57a7bcc02b49b6"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3672/Minga_0.1.0-dev.3672.dmg"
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
