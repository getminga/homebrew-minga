# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta668"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.668/minga_0.1.0-dev.668_macos_aarch64.tar.gz"
  sha256 "104fa811767aa7e3417372991279dc980d8e1bda1d42505f27c3aa4ad5f7cae3"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.668", shell_output("#{bin}/minga --version").strip
  end
end
