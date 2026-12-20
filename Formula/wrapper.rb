# typed: false
# frozen_string_literal: true

# Maintained by the heycupola/wrapper release workflow.
class Wrapper < Formula
  desc "Share a terminal with your own paired devices"
  homepage "https://wrapper.sh"
  version "0.3.0"
  # Wrapper Source License 1.0: source-available, not an SPDX or OSI license.
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-arm64.tar.gz"
      sha256 "12049dbbfd8d55b84e1ac42e0e893c145de938390d09479b31c6e7efed598a9b"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-x86_64.tar.gz"
      sha256 "3b05d3b6893b8be5f5614a0e3545995971d3e0c6ad758245090d13ad742ff697"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-arm64.tar.gz"
      sha256 "7fb1ae3c695c570175c00afc44af900d4a2d45001df869ad328e4818fffd7567"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-x86_64.tar.gz"
      sha256 "7b900ff6c1cc79010d0dccce067e78bea26433302075ef5415dc1386e276a87c"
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
