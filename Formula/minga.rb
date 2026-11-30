# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta574"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.574/minga_0.1.0-dev.574_macos_aarch64.tar.gz"
  sha256 "37af9ab4afe86b9372a130964b5fa07f756b8b6ae918b5829218e7d88c949e73"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.574", shell_output("#{bin}/minga --version").strip
  end
end
