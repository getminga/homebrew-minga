# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta526"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.526/minga_0.1.0-dev.526_macos_aarch64.tar.gz"
  sha256 "109dab96a58a0792781e45fe2a09a27400ec3e678eea122a6b1944bb121ed8c0"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.526", shell_output("#{bin}/minga --version").strip
  end
end
