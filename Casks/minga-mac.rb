# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3281"
  sha256 "18954b6e532488fb1b63320fa958693e1d2a2903516e6ac28ca46fd249cf1a3b"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3281/Minga_0.1.0-dev.3281.dmg"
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
