# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3560"
  sha256 "dd8654c33964f77d48891d8b3a2bc8781cb514a899c9e722dd524a67995d0458"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3560/Minga_0.1.0-dev.3560.dmg"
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
