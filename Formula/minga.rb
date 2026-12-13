# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3574"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3574/minga_0.1.0-dev.3574_macos_aarch64.tar.gz"
  sha256 "52ae0a5ad752efe14c53acb711c8bad3ca91890e1a4647fd1a419d0fe04d4be7"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3574", shell_output("#{bin}/minga --version").strip
  end
end
