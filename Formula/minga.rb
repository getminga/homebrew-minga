# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta584"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.584/minga_0.1.0-dev.584_macos_aarch64.tar.gz"
  sha256 "cc21d3c76ae56fe336becf7a8b9c9f6a5c81908c86fc6d534308f2bf19317111"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.584", shell_output("#{bin}/minga --version").strip
  end
end
