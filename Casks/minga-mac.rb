# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta553"
  sha256 "9c84724b817fe216b6492b379e50efac3e58a14d3575d6615cc6f651c4e5361f"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.553/Minga_0.1.0-dev.553.dmg"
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
