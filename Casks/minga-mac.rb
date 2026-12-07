# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3426"
  sha256 "fdab09fb2a69088627aceca89db5052f4012f934d17c4f08516129ee240c1718"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3426/Minga_0.1.0-dev.3426.dmg"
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
