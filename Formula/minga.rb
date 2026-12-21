# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3614"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3614/minga_0.1.0-dev.3614_macos_aarch64.tar.gz"
  sha256 "133bf4bb2c4aae68e4adcc862ee0c5b3c96988ffc40eb4ae5b28d4c0d521ce45"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3614", shell_output("#{bin}/minga --version").strip
  end
end
