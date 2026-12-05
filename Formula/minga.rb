# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3278"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3278/minga_0.1.0-dev.3278_macos_aarch64.tar.gz"
  sha256 "4a60e6afbef9526fb4ecb55b093f9f45238ed6b5096d63cf5a00a9460f7aee5e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3278", shell_output("#{bin}/minga --version").strip
  end
end
