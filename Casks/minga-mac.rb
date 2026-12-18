# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3597"
  sha256 "31652025f2adf95d01c56d59d046d0b6b933fe3718fa8d79e269a6362bbb9d43"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3597/Minga_0.1.0-dev.3597.dmg"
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
