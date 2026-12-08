# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3453"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3453/minga_0.1.0-dev.3453_macos_aarch64.tar.gz"
  sha256 "458ca37d598ff3e62b57cad4d3d8bc0bba49dfa2e6f361dbb7bd28ee73ccdabc"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3453", shell_output("#{bin}/minga --version").strip
  end
end
