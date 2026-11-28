# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta511"
  sha256 "54705908de3a0362e82992a7896ff9e381de968e35e6cd0d46edcfb22216edac"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.511/Minga_0.1.0-dev.511.dmg"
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
