# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta515"
  sha256 "f782d9acc4104071f8d555784f332a78e090d7ee23bd5ecf5e9f247cbb941942"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.515/Minga_0.1.0-dev.515.dmg"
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
