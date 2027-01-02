# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3674"
  sha256 "7805b227fe6ab216271d13c6f203f1148e5174b6c68dad8e953d5fd481a3ff37"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3674/Minga_0.1.0-dev.3674.dmg"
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
