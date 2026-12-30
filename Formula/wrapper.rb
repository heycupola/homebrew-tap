# typed: false
# frozen_string_literal: true

# Maintained by the heycupola/wrapper release workflow.
class Wrapper < Formula
  desc "Share a terminal with your own paired devices"
  homepage "https://wrapper.sh"
  version "0.6.0"
  # Wrapper Source License 1.0: source-available, not an SPDX or OSI license.
  license :cannot_represent

  # Prebuilt, so installing needs no Xcode Command Line Tools.
  bottle do
    root_url "https://github.com/heycupola/wrapper/releases/download/v0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "3b764a61a97cc255b2fbafcd048d09b76dffa5e270e8b382d9303add88e8ca6f"
    sha256 cellar: :any_skip_relocation, monterey:       "457f7157e3ef4edccf5c2e24b98e2598080ee9a79e7161d89db733280ba179d9"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "39e86ed9f225f09d8b85b5437f548b856035f4c607b2634fb9f78c675ee2c6d2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "57f8b1cb910ceb80c611478ad7d3d3f78d10a544ee0c6f2ef60a4861b6385ab2"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-arm64.tar.gz"
      sha256 "3b8401fc8f641b22055a60ee6606af86fa983dc1133cf5ac8fd7897bb49ec747"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-x86_64.tar.gz"
      sha256 "5f845d5488b0005b134f559877349e2c305f96af70cda301af29c7d207882650"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-arm64.tar.gz"
      sha256 "4be7e3dea4f9dd11f9a61ba2d6fe41e240ef4f40caf84dd017721f882b20b3a3"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-x86_64.tar.gz"
      sha256 "e90470e5818fec56ae1589bdffb9950eb5fb4e076b392da9cb16260324ab9f21"
    end
  end

  def install
    bin.install File.exist?("bin/wrapper") ? "bin/wrapper" : "wrapper"
  end

  def caveats
    <<~EOS
      Wrapper is source-available under the Wrapper Source License 1.0,
      not an open source license. Run `wrapper license` to read the terms.

      If you also installed with curl, $HOME/.wrapper/bin may shadow this
      binary. Check `command -v wrapper` before upgrading.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/wrapper --version").strip
  end
end
