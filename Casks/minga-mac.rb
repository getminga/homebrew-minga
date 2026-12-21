# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3613"
  sha256 "15651349a62d1a63699109152ebdcfc594072836a428a7422f842aab2e061ef1"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3613/Minga_0.1.0-dev.3613.dmg"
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
