# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta481"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.481/minga_0.1.0-dev.481_macos_aarch64.tar.gz"
  sha256 "a023e7f09be64dc5ca97ec4e482745b00f4cb94690207102eed8b1eac41f9883"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.481", shell_output("#{bin}/minga --version").strip
  end
end
