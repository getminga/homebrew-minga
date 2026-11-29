# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta531"
  sha256 "f0275480863954d5bd5a48c1a47d8a19f886d3e8d192c975068bf53fdcfa5b8c"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.531/Minga_0.1.0-dev.531.dmg"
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
