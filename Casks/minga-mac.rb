# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta580"
  sha256 "61d9200febdc56972e1d8f2513cddcfc3d7412b756d58dfb83561f5a36c66175"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.580/Minga_0.1.0-dev.580.dmg"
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
