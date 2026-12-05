# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3232"
  sha256 "3d75422d8efacbfa75c452f47735ed7793d41cf99903b6ce6bff5442137c01e8"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3232/Minga_0.1.0-dev.3232.dmg"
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
