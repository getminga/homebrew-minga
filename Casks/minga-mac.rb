# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3557"
  sha256 "12ee25c2181b45b79d3e0f7e0201c655d645a6a78065fc4c66fe3e68868cef5f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3557/Minga_0.1.0-dev.3557.dmg"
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
