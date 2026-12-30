# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3661"
  sha256 "986968e335de8aa1e261a92b9a30a4ca479b02cac82759f0af97fcef7a36bbaa"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3661/Minga_0.1.0-dev.3661.dmg"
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
