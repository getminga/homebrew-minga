# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3171"
  sha256 "b6b8839926dcd24359df6d1dccdd52b6df2d6a05b2dc6b75a0624e26d79f2ddc"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3171/Minga_0.1.0-dev.3171.dmg"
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
