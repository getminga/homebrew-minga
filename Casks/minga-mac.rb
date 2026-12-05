# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta3237"
  sha256 "fdfc62490051166dcbae5e5d922b2020d8952a4ac96b93ffb78a8b166650e018"

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3237/Minga_0.1.0-dev.3237.dmg"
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
