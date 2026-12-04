# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.4.5"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.5/opencode-darwin-arm64.zip"
      sha256 "97077ee772f5ec5f6a5ab9c8365b1022c3fe83368f4aec83d38eb544dfb3400e"
    else
      url "https://opencode.ai/files/bin/2.4.5/opencode-darwin-x64-baseline.zip"
      sha256 "c57a442a1ccc2a3e0a5c841710bbf056c2a1ded2478736a275b557cc71e29a9b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.5/opencode-linux-arm64.tar.gz"
      sha256 "d9728b00903624972871c9c19d5c66a1851f8499d532c93666acf5a465454a5e"
    else
      url "https://opencode.ai/files/bin/2.4.5/opencode-linux-x64-baseline.tar.gz"
      sha256 "51a439e5522d4dd05c2ac8e97cf3cfddeffdc3d4116f644acb901741d940fdff"
    end
  end

  def install
    bin.install "opencode"
  end
end
