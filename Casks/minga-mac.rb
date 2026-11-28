# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta481"
  sha256 "adca957eca00de4f16dd4a0aaf2c7865014a281ad68ebede28be122d38496db4"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.481/Minga_0.1.0-dev.481.dmg"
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
