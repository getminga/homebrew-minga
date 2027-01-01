# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3671"
  sha256 "b9cadb8613440d4502500f3e4dbf186bb74cf19077899f1e5431566d8c3777e5"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3671/Minga_0.1.0-dev.3671.dmg"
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
