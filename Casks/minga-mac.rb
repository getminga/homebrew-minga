# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3651"
  sha256 "2c6db485b855772c2c2c4678fb626efa18513ad1c1408aa0cf810ec3d856816b"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3651/Minga_0.1.0-dev.3651.dmg"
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
