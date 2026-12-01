# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta633"
  sha256 "22ebafffd9a0202b9d22afc69f33da77f2eb69a4a2852a4f5db9e9645acee6df"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.633/Minga_0.1.0-dev.633.dmg"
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
