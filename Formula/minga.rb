# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta578"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.578/minga_0.1.0-dev.578_macos_aarch64.tar.gz"
  sha256 "26e540f6c5b2865fed1da2bd16bedb981dd523c6d5d5033928e3d2c724bbb294"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.578", shell_output("#{bin}/minga --version").strip
  end
end
