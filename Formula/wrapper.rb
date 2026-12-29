# typed: false
# frozen_string_literal: true

# Maintained by the heycupola/wrapper release workflow.
class Wrapper < Formula
  desc "Share a terminal with your own paired devices"
  homepage "https://wrapper.sh"
  version "0.5.0"
  # Wrapper Source License 1.0: source-available, not an SPDX or OSI license.
  license :cannot_represent

  # Prebuilt, so installing needs no Xcode Command Line Tools.
  bottle do
    root_url "https://github.com/heycupola/wrapper/releases/download/v0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "38e8a26f4517cf92d3fa63eac373dfde818ff937afdaa75d512ab21643793475"
    sha256 cellar: :any_skip_relocation, monterey:       "8221de9019d49388f4327f9f9ead9902a91984461f6eea490569d39a8f7a3af4"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "7d32f331f6b055c04388b557dc5204b2befb99db2a081e9c83d0cfa9f1eefb09"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "47c8a6a47fc4ee99bc3bcf7f4d4556a3b922d862e6c532643755cf4609e73d1b"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-arm64.tar.gz"
      sha256 "50dfd7776e4721c2204d5ca7742c8f9931236908d0e2c17ae577f1911e31e53c"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-darwin-x86_64.tar.gz"
      sha256 "ff1ca7a25b72808da443eba296101a99bfbc5b77a180781408762134119af7ea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-arm64.tar.gz"
      sha256 "9acc0844b5180b0cf9ccf20969c4ad19d280919bfddc6c8659c1c551bcd93545"
    else
      url "https://github.com/heycupola/wrapper/releases/download/v#{version}/wrapper-linux-x86_64.tar.gz"
      sha256 "506b6b91016757b0ec59c16bb5bd80bc317002ec72d2a6e713964dbc6ad051c6"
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
