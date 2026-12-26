# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3637"
  sha256 "ad90ca9580a12b48079b6b2abbe1bc06299a68f9e1ebf2c2d1a7b3a350bc3197"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3637/Minga_0.1.0-dev.3637.dmg"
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
