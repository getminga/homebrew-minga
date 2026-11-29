# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta547"
  sha256 "07c4869671d6564335e5cb5d761e2819a28b4d598737fe675d4eb3733b1e86b8"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.547/Minga_0.1.0-dev.547.dmg"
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
