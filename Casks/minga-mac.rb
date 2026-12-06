# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3356"
  sha256 "c191549535b27dfed7a4ecb35ef2c9e4a140c9952b3189e3189b034f60e74c2f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3356/Minga_0.1.0-dev.3356.dmg"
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
