# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3228"
  sha256 "858e7c422e69921a76a5cb8e144199d216cc20870592df6c4f7697080262b194"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3228/Minga_0.1.0-dev.3228.dmg"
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
