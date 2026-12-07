# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3430"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3430/minga_0.1.0-dev.3430_macos_aarch64.tar.gz"
  sha256 "c97a2ebde682616053bb51edc0657dde3f112f6a538577a2e8e9c713cf27f693"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3430", shell_output("#{bin}/minga --version").strip
  end
end
