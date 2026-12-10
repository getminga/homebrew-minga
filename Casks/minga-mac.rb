# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3522"
  sha256 "d224c535578632f00289897ee1add521e76913c974b14e190a4c28db109549ca"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3522/Minga_0.1.0-dev.3522.dmg"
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
