# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3484"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3484/minga_0.1.0-dev.3484_macos_aarch64.tar.gz"
  sha256 "64b46e7fe2fc2fc05486912a71985da7269ad33fb743215d1bd5ec199147a50c"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3484", shell_output("#{bin}/minga --version").strip
  end
end
