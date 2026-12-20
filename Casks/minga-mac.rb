# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3608"
  sha256 "620ab2e4ed66fd9e56bdb4e41d5efc1e25de6cca0549052bd2b6815a1d646f40"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3608/Minga_0.1.0-dev.3608.dmg"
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
