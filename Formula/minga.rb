# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3535"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3535/minga_0.1.0-dev.3535_macos_aarch64.tar.gz"
  sha256 "5198067c9091d54d5cf9cc76977782be4269065f3d0db9236abea97aeafa33cc"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3535", shell_output("#{bin}/minga --version").strip
  end
end
