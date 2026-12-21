# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3614"
  sha256 "50f7586a6f93b2941f7012c87e8574afca2717fb849a069808d0860c380660b0"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3614/Minga_0.1.0-dev.3614.dmg"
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
