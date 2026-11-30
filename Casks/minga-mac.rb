# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta578"
  sha256 "cf623469bd5fddbd2ab0d37cbcb86c2af700a09cdc4c0e794a0028a98c3cb1dd"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.578/Minga_0.1.0-dev.578.dmg"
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
