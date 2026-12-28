# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3649"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3649/minga_0.1.0-dev.3649_macos_aarch64.tar.gz"
  sha256 "ecc8ea7fb46dc10294e5ec5322670b7a9009103b8dd98160e4ac6ef42bc16f7f"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3649", shell_output("#{bin}/minga --version").strip
  end
end
