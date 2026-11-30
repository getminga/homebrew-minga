# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta584"
  sha256 "0eb2f7313bff00557ecc78e902b5e33eba2f0904d057de565c1cfe8cc6bf3ac2"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.584/Minga_0.1.0-dev.584.dmg"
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
