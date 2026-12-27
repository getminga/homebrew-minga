# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3644"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3644/minga_0.1.0-dev.3644_macos_aarch64.tar.gz"
  sha256 "6b13ae5985e057891fbb4a4e2c35b6bd0a460de2af08cb8f7629894ce1bae261"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3644", shell_output("#{bin}/minga --version").strip
  end
end
