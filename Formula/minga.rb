# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta555"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.555/minga_0.1.0-dev.555_macos_aarch64.tar.gz"
  sha256 "8b7c5cdec50b7e9b0126a7b0cfcc93a33da99d0d6e1b394e3d09316b56d723f1"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.555", shell_output("#{bin}/minga --version").strip
  end
end
