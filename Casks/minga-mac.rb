# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3627"
  sha256 "ca2f1ee52f011246fcdfa0b2eb4d9571891c91b42fcdc626ec44fd63b6ae8c24"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3627/Minga_0.1.0-dev.3627.dmg"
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
