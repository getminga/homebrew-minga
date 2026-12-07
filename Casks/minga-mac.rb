# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3394"
  sha256 "cd56973c2e3a8aced5aadddd93e966d9cc8f0201c6038b4d551d8320657c7d67"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3394/Minga_0.1.0-dev.3394.dmg"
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
