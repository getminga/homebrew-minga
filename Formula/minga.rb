# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3633"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3633/minga_0.1.0-dev.3633_macos_aarch64.tar.gz"
  sha256 "70727bad65df80c6359ea1d64512aaa374fa61f66c6be6779e3716fc7b2b4962"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3633", shell_output("#{bin}/minga --version").strip
  end
end
