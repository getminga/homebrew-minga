# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3673"
  sha256 "05b73ece77fce701ed0b852a0a5575020e1f3fa144cf5829276771061a7652a6"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3673/Minga_0.1.0-dev.3673.dmg"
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
