# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3196"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3196/minga_0.1.0-dev.3196_macos_aarch64.tar.gz"
  sha256 "6948b321132a6208e64e31f88b3c4f4c47c426aaf636bdcff26e844eeffee913"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3196", shell_output("#{bin}/minga --version").strip
  end
end
