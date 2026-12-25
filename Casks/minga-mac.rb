# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3631"
  sha256 "bae97278fe5dd954383bb29ce0b4db4ac21b72fdc5d2506267ebf4bb5fb067fa"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3631/Minga_0.1.0-dev.3631.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
