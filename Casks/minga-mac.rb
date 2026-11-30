# frozen_string_literal: true

cask "minga-mac" do
  version "0.1.0beta585"
  sha256 "ee03f5f4927015cd565f914ff437ac1e001f03330b105b61c1213cc8e0a240f7"

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.585/Minga_0.1.0-dev.585.dmg"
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
