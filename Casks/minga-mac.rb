# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3649"
  sha256 "b6def4e9a87c5475c24a1fdce391ffadd6589eb349c3f88364e55ae14188305f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3649/Minga_0.1.0-dev.3649.dmg"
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
