# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3335"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3335/minga_0.1.0-dev.3335_macos_aarch64.tar.gz"
  sha256 "4b4060e41953923306dde9bc18a05c074ee5181d94fb9818ad3d50ff9bc8c78e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3335", shell_output("#{bin}/minga --version").strip
  end
end
