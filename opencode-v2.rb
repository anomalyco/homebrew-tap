# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.4"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.4/opencode-darwin-arm64.zip"
      sha256 "48cf893a28a3df18c03a541a2174dfe35fd0cdb316ceb841544500bcfaafc197"
    else
      url "https://opencode.ai/files/bin/2.6.4/opencode-darwin-x64-baseline.zip"
      sha256 "37520894f1dbbff89f9ff72ef06bc4a2506401114f68760828885bb0bcc6ab17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.4/opencode-linux-arm64.tar.gz"
      sha256 "14416c34a8b777a9f4f1631eb17b6c4d075c0c7b9a715d45eb7782217437af19"
    else
      url "https://opencode.ai/files/bin/2.6.4/opencode-linux-x64-baseline.tar.gz"
      sha256 "df2551f1e95cb7f2a2582643303693faf09d0cda16689d5f9f7b1ff380bdd170"
    end
  end

  def install
    bin.install "opencode"
  end
end
