# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta484"
  sha256 "66b6d0653830d182405cdb6e32e9073706bc5249ed25fdd3d72ba1028e378d09"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.484/Minga_0.1.0-dev.484.dmg"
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
