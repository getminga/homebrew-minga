# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta628"
  sha256 "66aa7dfb9e998ec1d837a8eaf7e5379ea12910bab80a0dbbd242e064af42cb24"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.628/Minga_0.1.0-dev.628.dmg"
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
