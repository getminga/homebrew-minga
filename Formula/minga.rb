# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3667"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3667/minga_0.1.0-dev.3667_macos_aarch64.tar.gz"
  sha256 "abf5aed1d2c3a29113366da7db268e7d6b603f1d0a9eb42bd64bb7738221cd49"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3667", shell_output("#{bin}/minga --version").strip
  end
end
