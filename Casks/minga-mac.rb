# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3378"
  sha256 "912787734d989816fe1cf809cbb454759cab55653d3d2a84799a5c824ebb214a"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3378/Minga_0.1.0-dev.3378.dmg"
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
