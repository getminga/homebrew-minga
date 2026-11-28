# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta490"
  sha256 "5b01bdaff637cc855b8f97ac9eae9c21650096b3d06731a7a6f8550572cd7eae"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.490/Minga_0.1.0-dev.490.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/jsmestad/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
