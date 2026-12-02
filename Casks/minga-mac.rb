# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta669"
  sha256 "23e9190ee7ef0e5e6b09c7c9162241a0270d05ee43d71269af65eab92884814b"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.669/Minga_0.1.0-dev.669.dmg"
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
