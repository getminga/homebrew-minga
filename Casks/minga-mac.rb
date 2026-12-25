# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3634"
  sha256 "01bd0b81ca5a57b68f1652abcb64b53d585cdacd8b75688167664c492786293f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3634/Minga_0.1.0-dev.3634.dmg"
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
