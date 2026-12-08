# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3445"
  sha256 "35828df55de58262a980da1e60ffcea545f74120df9ad1dc917ee0404e7f01b1"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3445/Minga_0.1.0-dev.3445.dmg"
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
