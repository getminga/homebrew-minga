# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3363"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3363/minga_0.1.0-dev.3363_macos_aarch64.tar.gz"
  sha256 "f20f4ecff5ad204474ef8192e6cf8b78cf6fe9d62c25a0b44b1f352b9f08b80d"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3363", shell_output("#{bin}/minga --version").strip
  end
end
