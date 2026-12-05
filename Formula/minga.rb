# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3232"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3232/minga_0.1.0-dev.3232_macos_aarch64.tar.gz"
  sha256 "51674386bcea18e57e51eeda5d78051fc8389c0becb58f2c3f32a3cd206c73a0"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3232", shell_output("#{bin}/minga --version").strip
  end
end
