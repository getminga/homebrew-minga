# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/jsmestad/minga"
  version "0.1.0beta539"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/jsmestad/minga/releases/download/v0.1.0-dev.539/minga_0.1.0-dev.539_macos_aarch64.tar.gz"
  sha256 "b04d5fe1477f3e95e3a5a9eae8cf91337239e592addb4b7a664c3adacf0d4e82"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.539", shell_output("#{bin}/minga --version").strip
  end
end
