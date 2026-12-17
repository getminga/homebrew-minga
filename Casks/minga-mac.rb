# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3591"
  sha256 "4443086817283b0f1f55831047e3a6c093210f47f56ccbd514c2737b827cb8fe"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3591/Minga_0.1.0-dev.3591.dmg"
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
