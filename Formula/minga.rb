# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3666"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3666/minga_0.1.0-dev.3666_macos_aarch64.tar.gz"
  sha256 "2944f17310eee0a575cbe8428838320cb04e8a527e1f78cbc22c580c9b0bd477"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3666", shell_output("#{bin}/minga --version").strip
  end
end
