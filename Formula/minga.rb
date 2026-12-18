# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3597"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3597/minga_0.1.0-dev.3597_macos_aarch64.tar.gz"
  sha256 "5e59a6d37b3ffa4056db977c3987ba05b248b6ab0a6774adc4ca756945ca9ca7"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3597", shell_output("#{bin}/minga --version").strip
  end
end
