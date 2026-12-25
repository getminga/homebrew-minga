# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3633"
  sha256 "321c13ca4f7eebefa7db228cbdbeae14225c64067e37643e437c29bad27a3dc3"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3633/Minga_0.1.0-dev.3633.dmg"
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
