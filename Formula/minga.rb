# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3575"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3575/minga_0.1.0-dev.3575_macos_aarch64.tar.gz"
  sha256 "d16f0e4e2c52a3e3c2e53e8afb3ab4da189891acf181d951d467baacd6ac191a"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3575", shell_output("#{bin}/minga --version").strip
  end
end
