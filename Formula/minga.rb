# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta575"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.575/minga_0.1.0-dev.575_macos_aarch64.tar.gz"
  sha256 "5832a5d4c544795ab2a01d23b8830bf1a44f15b73a34d6c2577f59fc3771541a"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.575", shell_output("#{bin}/minga --version").strip
  end
end
