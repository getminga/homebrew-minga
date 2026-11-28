# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta513"
  sha256 "d10b2f14850cdef8d405b41b34f0b75666caaeb966b2899017910e6d9435ad31"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.513/Minga_0.1.0-dev.513.dmg"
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
