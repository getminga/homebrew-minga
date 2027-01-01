# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3667"
  sha256 "34e5629852eb5614dfacb5665c800c6bd49faf1e46189adb665454f0cef9001a"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3667/Minga_0.1.0-dev.3667.dmg"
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
