# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta539"
  sha256 "3675db3c29345677aad7686274e020fb7a06154789434400eccc82b2efbf348f"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.539/Minga_0.1.0-dev.539.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/jsmestad/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
