# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3275"
  sha256 "f3ceef32e4c06f930383182d7666e705eb22aaf737d8c5b1ea3931d358d0b69a"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3275/Minga_0.1.0-dev.3275.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
