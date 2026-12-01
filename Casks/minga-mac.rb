# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta631"
  sha256 "5391aecd5a35e237ea67c4465138b9170ef9ece5419529d7c6e90b3004e24354"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.631/Minga_0.1.0-dev.631.dmg"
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
