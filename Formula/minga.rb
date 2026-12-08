# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3452"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3452/minga_0.1.0-dev.3452_macos_aarch64.tar.gz"
  sha256 "45ff5eb91ffb738999b41c2ba81761e7c511f2f4abd141020c56b5aa38b83244"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3452", shell_output("#{bin}/minga --version").strip
  end
end
