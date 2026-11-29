# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta548"
  sha256 "187d2e67f13921ba12a3b4f1bd99eec1437042d8e5a14a51813c332915cd049a"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.548/Minga_0.1.0-dev.548.dmg"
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
