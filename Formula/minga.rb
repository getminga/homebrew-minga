# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3592"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3592/minga_0.1.0-dev.3592_macos_aarch64.tar.gz"
  sha256 "ae87ccebaa4eb540250175ed9d65c5e037654a7a3f822493547c1fd01e7161c3"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3592", shell_output("#{bin}/minga --version").strip
  end
end
