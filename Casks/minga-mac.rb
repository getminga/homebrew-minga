# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3193"
  sha256 "7d527b99136d08845260332c9460d03f6b2cd72d1711d12e3e16bb86eaaf5757"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3193/Minga_0.1.0-dev.3193.dmg"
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
