# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta515"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.515/minga_0.1.0-dev.515_macos_aarch64.tar.gz"
  sha256 "fd13d7cd5caed9207a5eb0c8886c9bf86d75de93a8c6b9a6f84cad5d8f24f1eb"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.515", shell_output("#{bin}/minga --version").strip
  end
end
