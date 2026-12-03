# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3179"
  sha256 "b647fd5c0af4ca64423b28d39618d8ebd735f67d26cf9eb3daea8a746c755113"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3179/Minga_0.1.0-dev.3179.dmg"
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
