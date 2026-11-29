# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta568"
  sha256 "52e02068a898140524087517b57cad516365a18964d8fe01f275afc969070eea"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.568/Minga_0.1.0-dev.568.dmg"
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
