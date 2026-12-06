# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3363"
  sha256 "da94a82b9c5a6fc82492b8097970aa27bf1b42f0acf95a1f07c823a90476ee9f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3363/Minga_0.1.0-dev.3363.dmg"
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
