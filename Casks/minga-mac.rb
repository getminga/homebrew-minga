# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3196"
  sha256 "d15e5b02d85373a598f1cde1fb047cfc7ebfdb0deab02c9cee3d24dc22b10730"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3196/Minga_0.1.0-dev.3196.dmg"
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
