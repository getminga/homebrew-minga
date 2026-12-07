# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3438"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3438/minga_0.1.0-dev.3438_macos_aarch64.tar.gz"
  sha256 "81f218a8b5fc97d02cbd695bd709167ecf8843a20a7880d3ef53d42a9cf3fe6e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3438", shell_output("#{bin}/minga --version").strip
  end
end
