# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3171"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3171/minga_0.1.0-dev.3171_macos_aarch64.tar.gz"
  sha256 "a77b3a5648cb6f30a1d58859fd6959dc0c9c35571acb0cb5bfac801395d2da78"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3171", shell_output("#{bin}/minga --version").strip
  end
end
