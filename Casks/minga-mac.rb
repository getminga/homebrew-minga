# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3642"
  sha256 "d5520971dc4c445feb47e2b7e78d3bf5e137128b5c103b645601ac7a14da180d"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3642/Minga_0.1.0-dev.3642.dmg"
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
