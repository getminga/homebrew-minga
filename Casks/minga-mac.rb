# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3285"
  sha256 "cc76ea19b5c5070a1e6498594c7744e6a3abc545ca758e5084d281c2d6a64171"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3285/Minga_0.1.0-dev.3285.dmg"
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
