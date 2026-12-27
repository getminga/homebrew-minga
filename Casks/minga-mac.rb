# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3644"
  sha256 "f9f2746c2086475abcad2d9bc54ebcf9ae99eecd7c07dc0548ac81e6aada73fb"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3644/Minga_0.1.0-dev.3644.dmg"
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
