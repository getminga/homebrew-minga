# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3360"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3360/minga_0.1.0-dev.3360_macos_aarch64.tar.gz"
  sha256 "2bf75f197fb4125cf2b9b8259b8a6e97cb2117cec731982db91d2518145dd266"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3360", shell_output("#{bin}/minga --version").strip
  end
end
