# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3278"
  sha256 "c0869f1ee83e402c6835dfb7e43c0a04554b73e78636edf0b7620326b819594f"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3278/Minga_0.1.0-dev.3278.dmg"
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
