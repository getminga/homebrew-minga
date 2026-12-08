# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3449"
  sha256 "b80b66c46976e3556d144fc440364f4bd9fe89ee0d04914e8b9f570b6756d2bf"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3449/Minga_0.1.0-dev.3449.dmg"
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
