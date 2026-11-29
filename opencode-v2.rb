# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.4.3"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.3/opencode-darwin-arm64.zip"
      sha256 "81a7abcf4587e2d48ff814206a41ae9ff3937efec155eb4e74d4ba034e678233"
    else
      url "https://opencode.ai/files/bin/2.4.3/opencode-darwin-x64-baseline.zip"
      sha256 "ca22a1deb848ed90fd2bed5536f9ad0257c7273313132f7e3a40bb4461fec098"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.3/opencode-linux-arm64.tar.gz"
      sha256 "6c7390a391917b0c241a1530b2efb40ac7255d9a2c49dd363f5c7dc8178adaeb"
    else
      url "https://opencode.ai/files/bin/2.4.3/opencode-linux-x64-baseline.tar.gz"
      sha256 "1bf509e8055b00693bf14d1623fd74712a7c6c107565e2acf38044944e7535d7"
    end
  end

  def install
    bin.install "opencode"
  end
end
