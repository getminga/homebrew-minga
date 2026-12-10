# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3535"
  sha256 "3d6a60dd0e51603a66f9a5cd6f465c87fb4c6360549423b54efcb9120e830cba"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3535/Minga_0.1.0-dev.3535.dmg"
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
