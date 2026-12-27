# typed: false
# frozen_string_literal: true

# Maintained by the heycupola/wrapper release workflow.
class Wrapper < Formula
  desc "Share a terminal with your own paired devices"
  homepage "https://wrapper.sh"
  version "0.4.0"
  # Wrapper Source License 1.0: source-available, not an SPDX or OSI license.
  license :cannot_represent

  # Prebuilt, so installing needs no Xcode Command Line Tools.
  bottle do
    root_url "https://github.com/heycupola/wrapper/releases/download/v0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "b5dc6a76d9a7b6e8c273f1ac9543e91c7e38d610fbafd9f4a3b45778aac596fa"
    sha256 cellar: :any_skip_relocation, monterey:       "8dfbf4c1429a4e87d35e55972d9fdb4d5ccfdac75b49097374bc713329ccca3f"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "9b454d0a274e0cb4b999acc267dc52e2e000f9271581fbfedb69ccf9ef68d202"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "457e2eaa4737a0d5e9914066b55fc94ab749122463b8d07e1529ea03ba575466"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-arm64.tar.gz"
      sha256 "e9220e381d9f906f9ffa27547f6444a2570e6096d4b2befa8812a07ba08f11aa"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-x86_64.tar.gz"
      sha256 "a6d70f98760ae9877af997caa82613900d47790cf89c7a5549f08486018b2876"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-arm64.tar.gz"
      sha256 "cc557a0a613e40e46d5ef935e811529b611cf752116e5ada065b29df82b45620"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-x86_64.tar.gz"
      sha256 "9908842022821f46e4f0a9db4d36220915e47ac3179810eaa4622f68da4e86ce"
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
