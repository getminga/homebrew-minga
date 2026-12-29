# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3654"
  sha256 "f2aadc47fafea41b4542468f4cb75e64555c0558cd3884c2afe0960e6a1b2ea0"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3654/Minga_0.1.0-dev.3654.dmg"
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
