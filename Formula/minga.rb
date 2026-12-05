# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3217"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3217/minga_0.1.0-dev.3217_macos_aarch64.tar.gz"
  sha256 "cf9e7b6ecc767cdbfefc45d2fd30eaacd8cc14dbbfd538008b2273a3bcb8a9f5"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3217", shell_output("#{bin}/minga --version").strip
  end
end
