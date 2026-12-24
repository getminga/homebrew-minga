# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3627"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3627/minga_0.1.0-dev.3627_macos_aarch64.tar.gz"
  sha256 "b50c3cb848e2a191b005c74f61e93c8b5f9f942b10f943ba7d30027bc393cd8b"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3627", shell_output("#{bin}/minga --version").strip
  end
end
