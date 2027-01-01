# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3669"
  sha256 "6016d9a25c7d8ea190cf6b538285c43288675717d7f323073f244a7d6d8ac913"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3669/Minga_0.1.0-dev.3669.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
