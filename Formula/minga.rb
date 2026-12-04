# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3214"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3214/minga_0.1.0-dev.3214_macos_aarch64.tar.gz"
  sha256 "d52e19516d3ad1de422bf389e83f17a141c8a20ad24d7321e91e4b8e4de53e6e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3214", shell_output("#{bin}/minga --version").strip
  end
end
