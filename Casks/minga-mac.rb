# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3455"
  sha256 "3bf8db18c3634b6a1a03c8e070ba8049f6cff46c859ba7df7dc5ea16a6a05450"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3455/Minga_0.1.0-dev.3455.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
