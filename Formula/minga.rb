# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3654"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3654/minga_0.1.0-dev.3654_macos_aarch64.tar.gz"
  sha256 "f743e6f73a7c99f2d5f6cc631c21a64bb938dfe0a21bac51132fc50416c72613"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3654", shell_output("#{bin}/minga --version").strip
  end
end
