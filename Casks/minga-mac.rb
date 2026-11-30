# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta574"
  sha256 "18a033c18ea22b0fa7dc067dd6fe4aaf26789efe9129bc1793652afb8d61c012"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.574/Minga_0.1.0-dev.574.dmg"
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
