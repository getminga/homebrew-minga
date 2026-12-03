# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3181"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3181/minga_0.1.0-dev.3181_macos_aarch64.tar.gz"
  sha256 "157daeb6498045bf3ef0c52edad40b113ab1fcc6c1a3aaa99fd6e2d038cad173"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3181", shell_output("#{bin}/minga --version").strip
  end
end
