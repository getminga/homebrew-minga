# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3587"
  sha256 "d9820ab7edb39054efa600ee2c53421649adcc487e16828a6967a933adb2bf09"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3587/Minga_0.1.0-dev.3587.dmg"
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
