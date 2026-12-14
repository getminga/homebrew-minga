# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3575"
  sha256 "08b1b5fd2f6b2078e34decad456fdba7aae07c622d8ca2ad8fecad6d68a16038"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3575/Minga_0.1.0-dev.3575.dmg"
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
