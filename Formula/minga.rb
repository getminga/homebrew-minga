# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3560"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3560/minga_0.1.0-dev.3560_macos_aarch64.tar.gz"
  sha256 "4e50a75704a60429e8aa3a19a5b7014b0437220f16978d15e910ce9f37259a38"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3560", shell_output("#{bin}/minga --version").strip
  end
end
