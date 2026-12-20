# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3608"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3608/minga_0.1.0-dev.3608_macos_aarch64.tar.gz"
  sha256 "4a606fddd65b6a4b1532dc9a0f5cdb85dfb09249e3dc4444193afb1cb30691b0"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3608", shell_output("#{bin}/minga --version").strip
  end
end
