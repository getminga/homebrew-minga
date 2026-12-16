# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3589"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3589/minga_0.1.0-dev.3589_macos_aarch64.tar.gz"
  sha256 "eed7e21550050901bbf7ca42d622bd4c1adf2d75e20bf1b00d8a00fee957dd32"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3589", shell_output("#{bin}/minga --version").strip
  end
end
