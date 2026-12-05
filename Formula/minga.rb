# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3303"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3303/minga_0.1.0-dev.3303_macos_aarch64.tar.gz"
  sha256 "c4b6bd7406ea7360f8090865eb5dd890c1a3220599cfd9696638c0eb3fbc710c"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3303", shell_output("#{bin}/minga --version").strip
  end
end
