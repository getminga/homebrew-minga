# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta581"
  sha256 "cb87a49bdb297e211c3d794269951c12b0fb3f2834ce8ef7ade5727cf006fb52"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.581/Minga_0.1.0-dev.581.dmg"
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
