# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3603"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3603/minga_0.1.0-dev.3603_macos_aarch64.tar.gz"
  sha256 "212522959cd5e0bc67dc1ae9085082fc5d5549383dd74b10c92a425eb555fc4a"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3603", shell_output("#{bin}/minga --version").strip
  end
end
