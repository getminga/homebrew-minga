# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3634"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3634/minga_0.1.0-dev.3634_macos_aarch64.tar.gz"
  sha256 "6feb88cd09fadd492210d452fbf6aebf7c37fc95f69c42a9b238960be7b95a90"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3634", shell_output("#{bin}/minga --version").strip
  end
end
