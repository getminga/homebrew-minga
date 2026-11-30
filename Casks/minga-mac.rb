# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta575"
  sha256 "14274ffd4c45783eed345ec5af49e9b65c38f145f32f4e57c18d99c772ab7335"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.575/Minga_0.1.0-dev.575.dmg"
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
