# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3668"
  sha256 "8465765877ee86008f756165092854c0deef4417ce52bc7746f7cf8b0f2e6fd9"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3668/Minga_0.1.0-dev.3668.dmg"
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
