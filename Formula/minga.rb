# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta669"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.669/minga_0.1.0-dev.669_macos_aarch64.tar.gz"
  sha256 "68b75dec681efbe4685c0294b15d74ac011b77deb3fe9d7e6b0c9b37e8df391c"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.669", shell_output("#{bin}/minga --version").strip
  end
end
