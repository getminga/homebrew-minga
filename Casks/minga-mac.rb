# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta630"
  sha256 "2baff36a1b0c28915e945ff0b4e8db6389dcbc41b37b54305a76f6c00a4ca7b5"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.630/Minga_0.1.0-dev.630.dmg"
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
