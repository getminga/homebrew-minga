# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3665"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3665/minga_0.1.0-dev.3665_macos_aarch64.tar.gz"
  sha256 "9b6dd164703f08c1f5389cf4ba7f13fcfea2ff7297b1bac37b9d0deeb81d169b"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3665", shell_output("#{bin}/minga --version").strip
  end
end
