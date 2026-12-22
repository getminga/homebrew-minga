# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3616"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3616/minga_0.1.0-dev.3616_macos_aarch64.tar.gz"
  sha256 "51c8fe6bc061de6aeb63a8c6c3fe777528273fb668dbc1ca9a3e907c92776a7a"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3616", shell_output("#{bin}/minga --version").strip
  end
end
