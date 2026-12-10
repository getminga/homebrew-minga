# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3524"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3524/minga_0.1.0-dev.3524_macos_aarch64.tar.gz"
  sha256 "b50f4e773c5602b6d7850e544023d30fa2fd924e9bfaca32fecb30ac5a6d6856"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3524", shell_output("#{bin}/minga --version").strip
  end
end
