# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3525"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3525/minga_0.1.0-dev.3525_macos_aarch64.tar.gz"
  sha256 "898185d3b8da33f21517c8ddc9b6800a4f87f9842cea0964ee263485f1ed2f96"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3525", shell_output("#{bin}/minga --version").strip
  end
end
