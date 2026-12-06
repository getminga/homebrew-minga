# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3342"
  sha256 "e5e348b785aec5ea74ed7cf715b7f5a5017844515113cbf437185fffb15f83e8"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3342/Minga_0.1.0-dev.3342.dmg"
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
