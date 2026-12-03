# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3187"
  sha256 "262ca2ac18cce9269a59ef6ed743dc186b17d3e374c67fc32a725b27ea78da2b"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3187/Minga_0.1.0-dev.3187.dmg"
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
