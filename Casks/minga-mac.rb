# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3524"
  sha256 "8ba2756f98c14efe2c9df6dd014c62ee4de247f0fbe1a1a1693ac5fd1e588cc2"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3524/Minga_0.1.0-dev.3524.dmg"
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
