# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta571"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.571/minga_0.1.0-dev.571_macos_aarch64.tar.gz"
  sha256 "96e2976505e715294f3867ac117dcffd71b6cef986b7cb76c0ce1230bc7a6b7e"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.571", shell_output("#{bin}/minga --version").strip
  end
end
