# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta548"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.548/minga_0.1.0-dev.548_macos_aarch64.tar.gz"
  sha256 "b11c04e21f06027d3ae3e467fecbd5b1c73ab0f898a78e7e55413125bb3fd278"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.548", shell_output("#{bin}/minga --version").strip
  end
end
