# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3215"
  sha256 "78bd345e44849bd16f4fe8c18207eeacd72f0658134379cf7d44b61ef0444907"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3215/Minga_0.1.0-dev.3215.dmg"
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
