# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3339"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3339/minga_0.1.0-dev.3339_macos_aarch64.tar.gz"
  sha256 "92151c0f118d69c385cbcf9cf7ce10b1da7ede6e2c9ee4ee87cc5887920572eb"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3339", shell_output("#{bin}/minga --version").strip
  end
end
