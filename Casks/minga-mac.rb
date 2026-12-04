# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3214"
  sha256 "0daaf3123688567c4a1a9dfc044b18784dafd5d36c068aa936712b599ca815fc"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3214/Minga_0.1.0-dev.3214.dmg"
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
