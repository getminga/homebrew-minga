# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3671"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3671/minga_0.1.0-dev.3671_macos_aarch64.tar.gz"
  sha256 "4f8bc2fb9dbe5aa1183c2704100af2c66be446e593b651de096c257e0aeb4da2"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3671", shell_output("#{bin}/minga --version").strip
  end
end
