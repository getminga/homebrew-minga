# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta580"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.580/minga_0.1.0-dev.580_macos_aarch64.tar.gz"
  sha256 "d83eecfd544b4b1c745b3bb48ab28bd0d5c5159cd7986303c09a08851bbf656d"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.580", shell_output("#{bin}/minga --version").strip
  end
end
