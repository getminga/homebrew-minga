# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3643"
  sha256 "7566472ce0a65a1472fabe9c1deaacc84dc4408fa8ded09d3dc653271358be90"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3643/Minga_0.1.0-dev.3643.dmg"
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
