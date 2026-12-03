# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.4.4"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.4/opencode-darwin-arm64.zip"
      sha256 "c625fe4af6a9351b80f11eecb3932a58484bd3c83dd71dfe4428fbe327317b7b"
    else
      url "https://opencode.ai/files/bin/2.4.4/opencode-darwin-x64-baseline.zip"
      sha256 "b1e114feb0a9cac3b5e575d71f3cf5ed0cc2ac20afba56009fa63c8bfa336918"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.4/opencode-linux-arm64.tar.gz"
      sha256 "dabc62db332545a43a8fa176fefd99294527ddf44d882772a6a9b527430a2e9a"
    else
      url "https://opencode.ai/files/bin/2.4.4/opencode-linux-x64-baseline.tar.gz"
      sha256 "c70a43cb2fbbf9724aaba2c7fa47124f5af434f382083fab01508e08ed51c93c"
    end
  end

  def install
    bin.install "opencode"
  end
end
