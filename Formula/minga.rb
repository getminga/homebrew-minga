# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta557"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.557/minga_0.1.0-dev.557_macos_aarch64.tar.gz"
  sha256 "ea0cfdee91c0f84dd40542ed5c15951b85dc2334dddf68a8a3e5241ce818fba7"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.557", shell_output("#{bin}/minga --version").strip
  end
end
