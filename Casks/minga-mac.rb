# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta542"
  sha256 "979fb609a9eb7367f8975158d11b3ba392f4e80698f63b5b7bc66791f207b9c3"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.542/Minga_0.1.0-dev.542.dmg"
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
