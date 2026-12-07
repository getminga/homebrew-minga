# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3426"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3426/minga_0.1.0-dev.3426_macos_aarch64.tar.gz"
  sha256 "e79483fb3fa92f1701ba8d3b47ebc91a905cb0c6d14674d4a1f618a61857bf8e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3426", shell_output("#{bin}/minga --version").strip
  end
end
