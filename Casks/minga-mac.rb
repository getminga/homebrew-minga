# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta587"
  sha256 "79b6a1c8d1de568030388091c8008c7f335240797b7e399cac749ee38e638407"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.587/Minga_0.1.0-dev.587.dmg"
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
