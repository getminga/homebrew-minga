# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3185"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3185/minga_0.1.0-dev.3185_macos_aarch64.tar.gz"
  sha256 "582cf5237a2cbb9cac7dbff9bf7b10e8add50a04b9161a65d57f1b2e07a642fd"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3185", shell_output("#{bin}/minga --version").strip
  end
end
