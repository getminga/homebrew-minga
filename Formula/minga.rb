# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3338"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3338/minga_0.1.0-dev.3338_macos_aarch64.tar.gz"
  sha256 "5273151f6cb32728234f17662e6bdeb53e3ebdd40c187d8de314e624c6699fcd"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3338", shell_output("#{bin}/minga --version").strip
  end
end
