# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3228"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3228/minga_0.1.0-dev.3228_macos_aarch64.tar.gz"
  sha256 "8eca9a615879f62f17d6cd1b56fbc6356fa3a9928458a0d13943a21687c17b03"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3228", shell_output("#{bin}/minga --version").strip
  end
end
