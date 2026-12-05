# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3237"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3237/minga_0.1.0-dev.3237_macos_aarch64.tar.gz"
  sha256 "f228e805e22f1f33ada2c8ffb5dd3b329270f673dbe4dfcaa5eade0b796abc64"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3237", shell_output("#{bin}/minga --version").strip
  end
end
