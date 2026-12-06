# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3342"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3342/minga_0.1.0-dev.3342_macos_aarch64.tar.gz"
  sha256 "c690189420a0abf57baf10d1d7fc9aa2fbffeaa2de42f0313d74f143388f6e39"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3342", shell_output("#{bin}/minga --version").strip
  end
end
