# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta526"
  sha256 "7521abfa70e4d49775cb1687929b5df397df6134800ce1e508f105dae688a2f8"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.526/Minga_0.1.0-dev.526.dmg"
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
