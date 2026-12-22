# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.7"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.7/opencode-darwin-arm64.zip"
      sha256 "d9e33dc8611784f98bfdf290a43fa3cd08c6c3da81e241bea583fe09c728ce51"
    else
      url "https://opencode.ai/files/bin/2.6.7/opencode-darwin-x64-baseline.zip"
      sha256 "f903b6fc3554c1531b8425da925681b14f29a489ca35858851731ed85d7754f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.7/opencode-linux-arm64.tar.gz"
      sha256 "0dfa90d9c80b232d017b6d14432306e47ed491eb9e99efdf2a8c2b4e261ee184"
    else
      url "https://opencode.ai/files/bin/2.6.7/opencode-linux-x64-baseline.tar.gz"
      sha256 "528ca8f31e1260ac12e3a1898227637fec5254fd0286f0b56dbe740b8ba87217"
    end
  end

  def install
    bin.install "opencode"
  end
end
