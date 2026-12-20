# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.6"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.6/opencode-darwin-arm64.zip"
      sha256 "bb743972e90a818371c432e7076646b7fb2872b94c8b3ebd31717de4c636253d"
    else
      url "https://opencode.ai/files/bin/2.6.6/opencode-darwin-x64-baseline.zip"
      sha256 "49824b8285542ca3fa1650b0292ac67cc907b7b8371fa81c910281db9573043f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.6/opencode-linux-arm64.tar.gz"
      sha256 "503b9673ef2d38ff0ac9253388b9eb51a239d7d11af2fc8388d9872e0a67bba2"
    else
      url "https://opencode.ai/files/bin/2.6.6/opencode-linux-x64-baseline.tar.gz"
      sha256 "66c939505a2f03124afbe472501be419ab12c41458563ae09932c8bc6aa5072e"
    end
  end

  def install
    bin.install "opencode"
  end
end
