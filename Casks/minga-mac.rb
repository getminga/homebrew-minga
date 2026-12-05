# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3258"
  sha256 "012fb4b0eed9ee9ffff99b8895ebce303c93beb931ed50b89407cf1ccfdfffec"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3258/Minga_0.1.0-dev.3258.dmg"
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
