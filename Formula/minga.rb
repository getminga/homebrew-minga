# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3220"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3220/minga_0.1.0-dev.3220_macos_aarch64.tar.gz"
  sha256 "0b98eed25bfdcc9594773dd70e3939aa2128d1a11d5de8321624189e4e1524fa"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3220", shell_output("#{bin}/minga --version").strip
  end
end
