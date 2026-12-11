# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3559"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3559/minga_0.1.0-dev.3559_macos_aarch64.tar.gz"
  sha256 "9cd668c5c31f954732e4827b162a0c1ac77c17875c6bc5c459c634874c2e6c59"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3559", shell_output("#{bin}/minga --version").strip
  end
end
