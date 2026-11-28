# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta504"
  sha256 "92449d180bbc61af6ac92513f61be0e30227747368b0305304decefc8c0b186d"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.504/Minga_0.1.0-dev.504.dmg"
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
