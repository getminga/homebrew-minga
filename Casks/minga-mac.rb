# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta571"
  sha256 "f923ce712685861120cd8fc1d62720489c325408050a5f44acf11779cd4a4b43"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.571/Minga_0.1.0-dev.571.dmg"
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
