# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta513"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.513/minga_0.1.0-dev.513_macos_aarch64.tar.gz"
  sha256 "3d46bf1abaf9a29106e73673c486d3a3c7854d7344ecd044b21c66989ecb6f0d"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.513", shell_output("#{bin}/minga --version").strip
  end
end
