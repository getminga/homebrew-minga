# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta652"
  sha256 "5331e97690c349b430a0b93d9dcd1f4fa774447f0ab5a6b5d5cfea38e2958af0"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.652/Minga_0.1.0-dev.652.dmg"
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
