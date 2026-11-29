# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta540"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.540/minga_0.1.0-dev.540_macos_aarch64.tar.gz"
  sha256 "e88c0e66df8c14671aaba429f321669fc7e61ad47f5903cf44c67fb4a27bb9b0"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.540", shell_output("#{bin}/minga --version").strip
  end
end
