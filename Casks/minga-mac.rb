# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3632"
  sha256 "be933a57e27ada96beb0b0be963df1ba571f73b7333f8fe5d2369e5b33e058be"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3632/Minga_0.1.0-dev.3632.dmg"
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
