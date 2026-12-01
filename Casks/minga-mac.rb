# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta640"
  sha256 "6b778db5125a83a7b8f9928415d11c8a9afd985ca24a88e345ca70d9d4c99ef8"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.640/Minga_0.1.0-dev.640.dmg"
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
