# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta668"
  sha256 "463b72ae995bd355e966511db805c384f94bbf89b442de39bc80d8b31b2050b5"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.668/Minga_0.1.0-dev.668.dmg"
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
