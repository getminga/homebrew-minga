# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3384"
  sha256 "80427a3b0857b33f2e68c162283e62e92316c08aa08325e1fdc230f0b85a9dc7"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3384/Minga_0.1.0-dev.3384.dmg"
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
