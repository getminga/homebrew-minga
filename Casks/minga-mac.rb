# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3301"
  sha256 "c87ed86333a4855ea96ea47d43034132625db58497dabbbfcdaab423c28e83b6"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3301/Minga_0.1.0-dev.3301.dmg"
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
