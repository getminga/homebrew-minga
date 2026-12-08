# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3445"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3445/minga_0.1.0-dev.3445_macos_aarch64.tar.gz"
  sha256 "42def20ea1af591cb80cee7d04db0989d2ebca8632a5f424e82e1e39e0576b5e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3445", shell_output("#{bin}/minga --version").strip
  end
end
