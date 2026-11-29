# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta555"
  sha256 "7b07e04e63239e4fa21a0b2c6fb3afc8870069e1e63ddfeaa490cc774e00ed6a"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.555/Minga_0.1.0-dev.555.dmg"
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
