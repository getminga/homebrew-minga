# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered headless modal text editor and MCP bridge"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3651"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3651/minga_0.1.0-dev.3651_macos_aarch64.tar.gz"
  sha256 "4511aa8dd19e2e1b9947e3d6a48bb4200c41f4cc411b8d59fb98971511d9ec27"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3651", shell_output("#{bin}/minga --version").strip
  end
end
