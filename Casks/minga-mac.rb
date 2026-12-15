# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3586"
  sha256 "49f7ea99de4d3b30f36d153a2c0823530b8065230d5c3442657cd87d8bb68726"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3586/Minga_0.1.0-dev.3586.dmg"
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
