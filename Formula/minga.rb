# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta577"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.577/minga_0.1.0-dev.577_macos_aarch64.tar.gz"
  sha256 "8481f8ba0bd10ffee0491ba96d476c8243e2ac9d37d97d11e5301f97692cfc77"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.577", shell_output("#{bin}/minga --version").strip
  end
end
