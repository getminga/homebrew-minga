# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3672"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3672/minga_0.1.0-dev.3672_macos_aarch64.tar.gz"
  sha256 "31a90fd998d3e8774d6196f175020dd0d19fe2f8f8255ce49c0d1ff04e4342fe"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3672", shell_output("#{bin}/minga --version").strip
  end
end
