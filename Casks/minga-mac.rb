# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3559"
  sha256 "3e9df5f904469858020a0f244c3ea1634497666c2a315f9a04b95a7a093c32ec"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3559/Minga_0.1.0-dev.3559.dmg"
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
