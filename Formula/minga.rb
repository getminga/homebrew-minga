# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3598"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3598/minga_0.1.0-dev.3598_macos_aarch64.tar.gz"
  sha256 "044b9c9e60a4077a211e78fbf2c25a5e47b5c483c9918bb38796e634b67d405d"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3598", shell_output("#{bin}/minga --version").strip
  end
end
