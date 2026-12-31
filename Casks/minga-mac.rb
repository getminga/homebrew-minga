# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3664"
  sha256 "167b30112afe60d34ed235523f258a3e42d8a4092d9ea1e701c9edccdf186a81"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3664/Minga_0.1.0-dev.3664.dmg"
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
