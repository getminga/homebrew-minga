# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3572"
  sha256 "fc36bf2b748561844e40b6fa391cb550a3ef2bf8833ed6b81c076428478ed6d3"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3572/Minga_0.1.0-dev.3572.dmg"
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
