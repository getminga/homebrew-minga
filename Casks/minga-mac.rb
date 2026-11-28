# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta505"
  sha256 "d42e2065f88adee8fb953d45a6d20017cbb8959b034b9853e86c6f12bc382870"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.505/Minga_0.1.0-dev.505.dmg"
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
