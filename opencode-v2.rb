# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.0"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.0/opencode-darwin-arm64.zip"
      sha256 "e77676b026cac06f8a9866ba9dbc60faaf6146320113cffb173e966a2f4c2ea5"
    else
      url "https://opencode.ai/files/bin/2.6.0/opencode-darwin-x64-baseline.zip"
      sha256 "2819dfa44df3bb6cf8389a48fd117c9f0b22a95a913bfc8cb93b619402cfdc3e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.0/opencode-linux-arm64.tar.gz"
      sha256 "0a0429ab94b2a9ad398f1ebfbf55fc764a0d6ac885cb2ea113833cb823ed0b3d"
    else
      url "https://opencode.ai/files/bin/2.6.0/opencode-linux-x64-baseline.tar.gz"
      sha256 "140fc95561a32f527cd2508b5e4929df080c218d49865e8b87e11676e0d54541"
    end
  end

  def install
    bin.install "opencode"
  end
end
