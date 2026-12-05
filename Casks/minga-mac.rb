# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3217"
  sha256 "3092a04795ecd69452649587c106e127cb3a8da297cd63e765929c5672df763a"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3217/Minga_0.1.0-dev.3217.dmg"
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
