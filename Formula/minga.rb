# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3522"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3522/minga_0.1.0-dev.3522_macos_aarch64.tar.gz"
  sha256 "af51275f9bfef02c4da5c56d14bbf70016255f8ba9704de76c04fcc83473779e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3522", shell_output("#{bin}/minga --version").strip
  end
end
