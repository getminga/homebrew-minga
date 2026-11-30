# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta583"
  sha256 "f121bd473c591b6d697499df648ccafe877cc80de57acac8370ab0b89cf74295"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.583/Minga_0.1.0-dev.583.dmg"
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
