# typed: false
# frozen_string_literal: true

# Maintained by the heycupola/wrapper release workflow.
class Wrapper < Formula
  desc "Share a terminal with your own paired devices"
  homepage "https://wrapper.sh"
  version "0.7.0"
  # Wrapper Source License 1.0: source-available, not an SPDX or OSI license.
  license :cannot_represent

  # Prebuilt, so installing needs no Xcode Command Line Tools.
  bottle do
    root_url "https://github.com/heycupola/wrapper/releases/download/v0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "a5eb8f1805cc6febc86bb1f6c0b11e8d8e4387f0d737611e92ff5bcf9ca90f95"
    sha256 cellar: :any_skip_relocation, monterey:       "b3554d8db057d20112084e5ca641defe6f9308366bd525c2ccb07f44c519506e"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "2e495631aaea572c8cd3a0a153acf022bd4f4131718266ecb0ac61d998584a56"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "f702453db7fd031ed0041216dd85503bb817e3147efef4b05771b1d603432af7"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-arm64.tar.gz"
      sha256 "5266cbf280385f2defc02a6d003c062c1c1d49c3293777a8a50617fdce9a2250"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-x86_64.tar.gz"
      sha256 "f901c37f308f01f1fdcf0413a758e967b6b80fe3b5b2d527149157abc2f05a17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-arm64.tar.gz"
      sha256 "17be0879883ec187823896c853cc58039cc01848eea4c73f68761ba71421f91d"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-x86_64.tar.gz"
      sha256 "78a1f3f8ff7bf94da33c53978c2a176e4d3b239fd4a1f79f573fb3d8c092537d"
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
