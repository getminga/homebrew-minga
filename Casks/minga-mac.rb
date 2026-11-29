# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta544"
  sha256 "702da4df6b26e21acb2b430a7559260df10b3086aa5663b56775872c59926fea"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.544/Minga_0.1.0-dev.544.dmg"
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
