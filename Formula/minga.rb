# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta536"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.536/minga_0.1.0-dev.536_macos_aarch64.tar.gz"
  sha256 "de58a0c4de354d2a1d673e54782d9d1925cd6f70628afbffd6d78b7eebcb89c6"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.536", shell_output("#{bin}/minga --version").strip
  end
end
