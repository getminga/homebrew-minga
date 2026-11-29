# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta560"
  sha256 "1972f6c03d3aeb87e644391e918605c74f4436bc56519e6a10702ba0ca42b388"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.560/Minga_0.1.0-dev.560.dmg"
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
