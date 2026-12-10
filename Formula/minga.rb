# frozen_string_literal: true

class Minga < Formula
  desc "BEAM-powered modal text editor for the terminal"
  homepage "https://github.com/getminga/minga"
  version "0.1.0beta3521"
  license "MIT"

  depends_on macos: :tahoe

  depends_on ArchRequirement => :arm64

  url "https://github.com/getminga/minga/releases/download/v0.1.0-dev.3521/minga_0.1.0-dev.3521_macos_aarch64.tar.gz"
  sha256 "f0bf228dcfcc7cb931f3bb937925a4093712eeaf83257f7b2ba971d3760d13d3"

  def install
    # Homebrew stages inside the archive's single minga/ directory.
    libexec.install Dir.children(".")
    bin.install_symlink libexec/"launchers/minga"
  end

  test do
    assert_equal "minga 0.1.0-dev.3521", shell_output("#{bin}/minga --version").strip
  end
end
