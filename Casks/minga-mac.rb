# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta634"
  sha256 "21329a1ffeb2d99cd5be8aad71913b55ee42e4245264d1f0c01654258d39dc04"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.634/Minga_0.1.0-dev.634.dmg"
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
