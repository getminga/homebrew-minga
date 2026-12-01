# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta636"
  sha256 "76927eb268711087f96189aba84bf26e91df6bd03ba10fcfe22ce41eee564d7f"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.636/Minga_0.1.0-dev.636.dmg"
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
