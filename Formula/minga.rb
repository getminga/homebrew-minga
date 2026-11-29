# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta531"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.531/minga_0.1.0-dev.531_macos_aarch64.tar.gz"
  sha256 "a41e2f0dae948b855d11fe25c8cd4bfe04186f4cab71d94387a1aa1bb557f679"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.531", shell_output("#{bin}/minga --version").strip
  end
end
