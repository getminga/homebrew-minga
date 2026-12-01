# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta628"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.628/minga_0.1.0-dev.628_macos_aarch64.tar.gz"
  sha256 "55bf1541b2d2e75952cf308a5ffde5c84ee7e630156981c2d700062a81a8d739"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.628", shell_output("#{bin}/minga --version").strip
  end
end
