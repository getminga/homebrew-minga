# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3193"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3193/minga_0.1.0-dev.3193_macos_aarch64.tar.gz"
  sha256 "728719fa1ef4bee5342911588dc75433d370ec43a3dbe3acfd1ecd1b7751ef6f"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3193", shell_output("#{bin}/minga --version").strip
  end
end
