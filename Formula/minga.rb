# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3451"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3451/minga_0.1.0-dev.3451_macos_aarch64.tar.gz"
  sha256 "2c196c9fb0601a0c4876ea136424ec283622569fa3fa2df217c3f90e9dbc31eb"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3451", shell_output("#{bin}/minga --version").strip
  end
end
