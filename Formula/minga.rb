# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta673"
  license "MIT"

  depends_on macos: :sequoia

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.673/minga_0.1.0-dev.673_macos_aarch64.tar.gz"
  sha256 "0f8c0fb08886ab1f07c2aec3052c2a00a4bc7661c2581852308b339a5512d077"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.673", shell_output("#{bin}/minga --version").strip
  end
end
