# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3648"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3648/minga_0.1.0-dev.3648_macos_aarch64.tar.gz"
  sha256 "39395d20bff7e64a7189cbdd06215a62edb9b700e1eea05a9fc82893ed8db952"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3648", shell_output("#{bin}/minga --version").strip
  end
end
