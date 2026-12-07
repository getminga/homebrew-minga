# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3420"
  sha256 "d69baf5da3adf3567b310a879ab790173534bee9bfb23e2541a14bf622bcaf3f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3420/Minga_0.1.0-dev.3420.dmg"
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
