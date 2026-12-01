# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta636"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.636/minga_0.1.0-dev.636_macos_aarch64.tar.gz"
  sha256 "0c447990c0ffd45423fdfa8fd08987690c6142938e0264e7c6c4dca0e65c773c"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.636", shell_output("#{bin}/minga --version").strip
  end
end
