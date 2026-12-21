# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3612"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3612/minga_0.1.0-dev.3612_macos_aarch64.tar.gz"
  sha256 "c00498ef57313c9f11ed4676ca6bdb879a1af7bed3342765513adfbb498be7d4"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3612", shell_output("#{bin}/minga --version").strip
  end
end
