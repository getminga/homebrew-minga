# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta585"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.585/minga_0.1.0-dev.585_macos_aarch64.tar.gz"
  sha256 "0ded02d7bc4cad4090b7ba8c521739c2c55fd3d097fd190224c0fe3955afc33e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.585", shell_output("#{bin}/minga --version").strip
  end
end
