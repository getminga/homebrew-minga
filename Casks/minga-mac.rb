# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta535"
  sha256 "6778a57579ee5998256c16e5e5ced7db2e7aa028dde58292a8211dd19d10b1da"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.535/Minga_0.1.0-dev.535.dmg"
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
