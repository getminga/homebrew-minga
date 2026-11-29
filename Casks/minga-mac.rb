# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta540"
  sha256 "2d53fed7373a575a4e70e593a2e00f695c7c816a0df8cb6a3480b0fcd1ede4f2"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.540/Minga_0.1.0-dev.540.dmg"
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
