# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta552"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.552/minga_0.1.0-dev.552_macos_aarch64.tar.gz"
  sha256 "7f165102305be1377d215565c37af72471f9ef8c0b8b2eedd4c6d361e88d27aa"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.552", shell_output("#{bin}/minga --version").strip
  end
end
