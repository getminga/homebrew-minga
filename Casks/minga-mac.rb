# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta576"
  sha256 "7b8596f9039976c3768652b61022285816c5b9ddae50a54ca906c577fd1cf384"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.576/Minga_0.1.0-dev.576.dmg"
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
