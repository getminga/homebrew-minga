# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta506"
  sha256 "0c5f5342a0cac2d12f97e0b0456afb9b8aad7f16c7a00d53cd92f2acb85b1218"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.506/Minga_0.1.0-dev.506.dmg"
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
