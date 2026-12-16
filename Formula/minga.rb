# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3587"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3587/minga_0.1.0-dev.3587_macos_aarch64.tar.gz"
  sha256 "a4b6ca96818900c09b32de9a3cbc2974d5259c6ecd9ec39dbcce972b06806edd"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3587", shell_output("#{bin}/minga --version").strip
  end
end
