# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3661"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3661/minga_0.1.0-dev.3661_macos_aarch64.tar.gz"
  sha256 "a806ea2c742995a894ad31b9eeb15898f0e4af1d7a0aa64b98907ab399966bab"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3661", shell_output("#{bin}/minga --version").strip
  end
end
