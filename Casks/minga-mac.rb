# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3177"
  sha256 "6fb1cf2ddaea50f3660dace255385b250d5502ca456b2a25bb75d5346253dae7"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3177/Minga_0.1.0-dev.3177.dmg"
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
