# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3210"
  sha256 "3ea7c217a5740a5246fbcbcac4e996ff72046961c4bd5bdfa166f7ef83af4433"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3210/Minga_0.1.0-dev.3210.dmg"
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
