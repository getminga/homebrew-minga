# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3673"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3673/minga_0.1.0-dev.3673_macos_aarch64.tar.gz"
  sha256 "a2feb5d3a9c9f9ccdf5fdb9f5b3d6fbf58a1d08da5fb84785cd38b13379ce327"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3673", shell_output("#{bin}/minga --version").strip
  end
end
