# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3215"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3215/minga_0.1.0-dev.3215_macos_aarch64.tar.gz"
  sha256 "1f9ed50d8bf8fd57da92353d0596861d2338a4bf8ec428c4d7ad164a2c32d23f"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3215", shell_output("#{bin}/minga --version").strip
  end
end
