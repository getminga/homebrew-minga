# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta673"
  sha256 "e1646e6eb4afd89902f19f66a398a0cc29f3b3c212e18794c642a17d56e83955"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.673/Minga_0.1.0-dev.673.dmg"
  name "Minga"
  desc "BEAM-powered modal text editor with native macOS GUI"
  homepage "https://github.com/getminga/minga"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Minga.app"

  zap trash: [
    "~/Library/Application Support/minga",
    "~/Library/Preferences/com.minga.minga-mac.plist",
    "~/Library/Caches/com.minga.minga-mac",
  ]
end
