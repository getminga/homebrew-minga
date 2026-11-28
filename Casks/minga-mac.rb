# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta500"
  sha256 "2e2d11b8b418f3d4a61d452966725cf8fdca34d37d31e784a6f22bfb056fa5be"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.500/Minga_0.1.0-dev.500.dmg"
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
