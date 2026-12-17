# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.6.3"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.3/opencode-darwin-arm64.zip"
      sha256 "71c7051112ad19fe2d4ed7c4351fe5c77180a74cbe69372ab43ab3c65dfedf4e"
    else
      url "https://opencode.ai/files/bin/2.6.3/opencode-darwin-x64-baseline.zip"
      sha256 "47cbfbe7d9dd488b2b1d0aa163283609e73f6baa1dea13e9223a7a89f01c4249"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.6.3/opencode-linux-arm64.tar.gz"
      sha256 "f540910c70ee7c5e2cc866c2bf7c2877a1f53bdf40e2b110ec0fdc8c643915b0"
    else
      url "https://opencode.ai/files/bin/2.6.3/opencode-linux-x64-baseline.tar.gz"
      sha256 "26959fd66d96c5d9241d308725a98abfdece1937174198f5a400418b2f4a7d30"
    end
  end

  def install
    bin.install "opencode"
  end
end
