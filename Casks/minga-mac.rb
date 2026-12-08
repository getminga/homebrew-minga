# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3451"
  sha256 "092a8d3e41d15d29dc372e86955e6b9acc1be8d1cb69f526d8148115e9f7c663"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3451/Minga_0.1.0-dev.3451.dmg"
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
