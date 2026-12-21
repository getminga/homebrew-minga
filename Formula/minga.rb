# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3613"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3613/minga_0.1.0-dev.3613_macos_aarch64.tar.gz"
  sha256 "981bf4f5d31c3d1971ecbabe4a6a68a95c1c3db0a34b330c2bf4b127c7aa5b10"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3613", shell_output("#{bin}/minga --version").strip
  end
end
