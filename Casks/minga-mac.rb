# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3452"
  sha256 "fdb6ced288b0873b1823b04a2dff6ebdbac2f56381040bb7cf917e6f24db381c"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3452/Minga_0.1.0-dev.3452.dmg"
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
