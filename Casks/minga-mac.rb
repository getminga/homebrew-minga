# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta552"
  sha256 "3b1713f8b18f7a00a957abb3566e882d9933a63877776b4a50b24dc9a43efbb8"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.552/Minga_0.1.0-dev.552.dmg"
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
