# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta541"
  sha256 "1a5997bcd22383f9400a8170ccb2d65245c8850d7b9bc216bb4b973098e7cdaa"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.541/Minga_0.1.0-dev.541.dmg"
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
