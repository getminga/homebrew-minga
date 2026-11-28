# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta505"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.505/minga_0.1.0-dev.505_macos_aarch64.tar.gz"
  sha256 "2510bdb7132fd8f6bf6c75dacdaaea6830fe9cee197a218d58549f22616e330a"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.505", shell_output("#{bin}/minga --version").strip
  end
end
