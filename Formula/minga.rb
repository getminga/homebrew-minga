# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta629"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.629/minga_0.1.0-dev.629_macos_aarch64.tar.gz"
  sha256 "901a1267c8ea53d75f7619eb162d1c5604724089f6fda7dfecbcd4e078f6465a"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.629", shell_output("#{bin}/minga --version").strip
  end
end
