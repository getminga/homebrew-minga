# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3616"
  sha256 "58619b486645167df8e0a3b78d7bf751bc90dfd99744f7ddc722cbd3106a0a46"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3616/Minga_0.1.0-dev.3616.dmg"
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
