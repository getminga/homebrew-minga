# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3631"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3631/minga_0.1.0-dev.3631_macos_aarch64.tar.gz"
  sha256 "c9400ca3028a28d7b7bc4d441465c7444c7d3a8486f1d4cf869ebd675e75d590"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3631", shell_output("#{bin}/minga --version").strip
  end
end
