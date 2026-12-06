# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3356"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3356/minga_0.1.0-dev.3356_macos_aarch64.tar.gz"
  sha256 "bcf4502bc5d98285e21be4e8cead065552fa6cfb1ddfa0ad182160cd609ada5d"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3356", shell_output("#{bin}/minga --version").strip
  end
end
