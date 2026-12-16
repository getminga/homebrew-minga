# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3589"
  sha256 "b2e5ee1442eac458b8fcda7eff26eccc5a60d30a9402e8e4a6af719d2fb88673"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3589/Minga_0.1.0-dev.3589.dmg"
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
