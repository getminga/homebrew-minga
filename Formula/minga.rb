# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3455"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3455/minga_0.1.0-dev.3455_macos_aarch64.tar.gz"
  sha256 "68e0c2427c5f64c6ca87d71e2e29a67bf3d648fed0fd5869a3f6b637dfa050e8"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3455", shell_output("#{bin}/minga --version").strip
  end
end
