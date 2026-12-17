# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.1"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.1/opencode-darwin-arm64.zip"
      sha256 "9e7a7088b10584442031523d6881a105f9b8cf290ff2dab3bb1f28ee1876c7b9"
    else
      url "https://opencode.ai/files/bin/2.6.1/opencode-darwin-x64-baseline.zip"
      sha256 "7688f85d7faf9b1d016617c24de216685ac084fb639e45e381337cc4d73ce7e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.1/opencode-linux-arm64.tar.gz"
      sha256 "cbd33246b6e4766fc9f0fc6eae5617fbe9dc926aac841d6e6c1090ad4f8925b1"
    else
      url "https://opencode.ai/files/bin/2.6.1/opencode-linux-x64-baseline.tar.gz"
      sha256 "90802c57ae6c1aab322744314812c9ca4c9aee5ea994d3f79d55d48036e5ea02"
    end
  end

  def install
    bin.install "opencode"
  end
end
