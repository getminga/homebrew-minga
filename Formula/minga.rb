# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3572"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3572/minga_0.1.0-dev.3572_macos_aarch64.tar.gz"
  sha256 "e10a762806ffd77a471d5202afcdf291efec97514889a0f7a0a295d2b6e9d6d9"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3572", shell_output("#{bin}/minga --version").strip
  end
end
