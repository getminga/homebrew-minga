# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3335"
  sha256 "06730612a0e6f7e979a9e87385ce96a9e56a923d23544c32d4ec6e6ae973e00e"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3335/Minga_0.1.0-dev.3335.dmg"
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
