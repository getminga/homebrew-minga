# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3378"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3378/minga_0.1.0-dev.3378_macos_aarch64.tar.gz"
  sha256 "5ee4569c1abaefd36d4e997352c20df3c8ec0bf8110613904945ea70f6c56d28"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3378", shell_output("#{bin}/minga --version").strip
  end
end
