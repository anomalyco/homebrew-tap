# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.4.6"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.6/opencode-darwin-arm64.zip"
      sha256 "95a6c89aa5e6a73ba96ce74ac991c2a9069e15dee55b06abc3ef0b8c8bcc952e"
    else
      url "https://opencode.ai/files/bin/2.4.6/opencode-darwin-x64-baseline.zip"
      sha256 "12943ceca75880f90e65e1f1ebb56024e8efe959aab736bcb7a21372326b3089"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.4.6/opencode-linux-arm64.tar.gz"
      sha256 "80cc40d5e38bdd55b70582cb640b94a2f66d336868d3683d1265304119df65b1"
    else
      url "https://opencode.ai/files/bin/2.4.6/opencode-linux-x64-baseline.tar.gz"
      sha256 "fea03236fe825c9fcdebe879dc227d88031580656769fb38742ccdd7cce90fa9"
    end
  end

  def install
    bin.install "opencode"
  end
end
