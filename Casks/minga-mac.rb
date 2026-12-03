# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3185"
  sha256 "a6ef00113a192e161274f95e33b519a1fbaf3800e431dcc721fb909f51c3ac33"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3185/Minga_0.1.0-dev.3185.dmg"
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
