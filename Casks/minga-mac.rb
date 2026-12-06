# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3339"
  sha256 "35f63e8c678233bcffd0b5fe1e1d44660f478ffc2e6ab2bb209a56fd2d924a58"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3339/Minga_0.1.0-dev.3339.dmg"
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
