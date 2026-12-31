# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3664"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3664/minga_0.1.0-dev.3664_macos_aarch64.tar.gz"
  sha256 "add7c27cf465dbb74082466f5a5d8c433059709ddddb5a56c06b94a67acc89b6"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3664", shell_output("#{bin}/minga --version").strip
  end
end
