# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3258"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3258/minga_0.1.0-dev.3258_macos_aarch64.tar.gz"
  sha256 "c36471d047c4927ba0f18657b842f571c1648b94aa31ba508fc9f461b4ba3077"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3258", shell_output("#{bin}/minga --version").strip
  end
end
