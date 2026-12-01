# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta629"
  sha256 "0f77599cb312b04890b2905a1f675c124699a13ef9456db233854af9bcd3c6fd"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.629/Minga_0.1.0-dev.629.dmg"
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
