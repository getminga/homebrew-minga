# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta506"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.506/minga_0.1.0-dev.506_macos_aarch64.tar.gz"
  sha256 "3c6c74aeb3356f7aefcea31abd70207ca336ea3b0a918b0bb10d69a2b5e2a001"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.506", shell_output("#{bin}/minga --version").strip
  end
end
