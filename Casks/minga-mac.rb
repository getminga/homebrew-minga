# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3525"
  sha256 "875f7e8e6ac13452773a80c4ce8e79a135bce25825c3d2f18d9ecfa27437d6a9"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3525/Minga_0.1.0-dev.3525.dmg"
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
