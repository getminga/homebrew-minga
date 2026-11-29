# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta536"
  sha256 "a88794c6b539a4c4dc8088ac00d9f5e298fbd34f08f7cabb657bba401bfd187b"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.536/Minga_0.1.0-dev.536.dmg"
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
