# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.7.0"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.7.0/opencode-darwin-arm64.zip"
      sha256 "241b846a3008c6b5ca091f50d9cedcfcebd21b298d51e9b83c451bb2821a055c"
    else
      url "https://opencode.ai/files/bin/2.7.0/opencode-darwin-x64-baseline.zip"
      sha256 "9bcce90660ab5f1e95e255d6f4fb7c4eaabfbd521fedd701e72d24b6bfa5c2bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.7.0/opencode-linux-arm64.tar.gz"
      sha256 "15ed34ebf68256a86b808ccbd99d32e9ab654186487c06d8199acb662edb498a"
    else
      url "https://opencode.ai/files/bin/2.7.0/opencode-linux-x64-baseline.tar.gz"
      sha256 "da3079ad0a80fa2c4c751ac5a14e1d6f7877f2529cbc417a039fe563e7171c60"
    end
  end

  def install
    bin.install "opencode"
  end
end
