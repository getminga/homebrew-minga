# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3376"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3376/minga_0.1.0-dev.3376_macos_aarch64.tar.gz"
  sha256 "b7de6e494c3988ee845e9931572bca1d4caa9c4f2a99d1f573969179d5b90190"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3376", shell_output("#{bin}/minga --version").strip
  end
end
