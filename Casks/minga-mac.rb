# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3484"
  sha256 "d567825dc0d7becb48cebf64e812ff31a4550a3557b8947c11059d7d90d92cd9"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3484/Minga_0.1.0-dev.3484.dmg"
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
