# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3574"
  sha256 "79017aafa4bd2db3161d9ddc883c9e3ce3eb044406a8fb58d6319228d5136ac9"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3574/Minga_0.1.0-dev.3574.dmg"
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
