# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta560"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.560/minga_0.1.0-dev.560_macos_aarch64.tar.gz"
  sha256 "84e55e4bfb5c1137069203b6556e9f686078c80d24d0e7f8a788a0a1e2020cd6"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.560", shell_output("#{bin}/minga --version").strip
  end
end
