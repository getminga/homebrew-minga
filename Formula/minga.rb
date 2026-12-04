# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3210"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3210/minga_0.1.0-dev.3210_macos_aarch64.tar.gz"
  sha256 "50fe5f2ec4aa136b47cf27f3317f99746e888b528e8b564ef74a931a357d06d9"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3210", shell_output("#{bin}/minga --version").strip
  end
end
