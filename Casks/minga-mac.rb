# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3592"
  sha256 "b33032c33890add697134e95d4ac22bab7904e43254ffd52939e0253ea345a78"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3592/Minga_0.1.0-dev.3592.dmg"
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
