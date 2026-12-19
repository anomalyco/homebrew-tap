# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.5"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.5/opencode-darwin-arm64.zip"
      sha256 "a382e36fb99b01ef514c3320f570344c0ab40afbea54489eee70b8387e485081"
    else
      url "https://opencode.ai/files/bin/2.6.5/opencode-darwin-x64-baseline.zip"
      sha256 "f92425b1e84f73b91970966d8993bab934d7c88e051db8f2eba90d5d1c0dcc92"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.5/opencode-linux-arm64.tar.gz"
      sha256 "4e0eff937a94ea45a354ad91b8de361893e339b6dd8ee75551f2f4ced71bcb00"
    else
      url "https://opencode.ai/files/bin/2.6.5/opencode-linux-x64-baseline.tar.gz"
      sha256 "cf5c94301005eb2691aa526a1fb5f2295ad87cea960b8c10af1efa3e0857c668"
    end
  end

  def install
    bin.install "opencode"
  end
end
