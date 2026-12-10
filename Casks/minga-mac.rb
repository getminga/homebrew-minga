# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3521"
  sha256 "ea813a709343a1049431028032b84c396a08277fea058bc060ced2ef78488bb6"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3521/Minga_0.1.0-dev.3521.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
