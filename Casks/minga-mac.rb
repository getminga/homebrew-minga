# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3224"
  sha256 "8b25058da311d9cf82a96e08194910c221829e75e174e76cc840a44b71a60e31"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3224/Minga_0.1.0-dev.3224.dmg"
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
