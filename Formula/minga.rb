# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta553"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.553/minga_0.1.0-dev.553_macos_aarch64.tar.gz"
  sha256 "cd514298f6174ff68477a40b4f6a61fc7e471e8c4e8645f5a4d85cdfe561d5a7"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.553", shell_output("#{bin}/minga --version").strip
  end
end
