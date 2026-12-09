# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.5.1"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.5.1/opencode-darwin-arm64.zip"
      sha256 "f24bb17c7176a9064827b5098d953583aed4df89b01432ae99abfe3e6068e5ca"
    else
      url "https://opencode.ai/files/bin/2.5.1/opencode-darwin-x64-baseline.zip"
      sha256 "7229c7d222331360dd647ec8adb158866a53f7ee8918dfecff12e72f1ca4b437"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.5.1/opencode-linux-arm64.tar.gz"
      sha256 "6afc1b953127381518082622e338aec53d4f11f4840d99c3123e3b8845f23372"
    else
      url "https://opencode.ai/files/bin/2.5.1/opencode-linux-x64-baseline.tar.gz"
      sha256 "44fb9fb3de611c98ea42a1f5b5fc016952044f69afafd392b86f867b64291def"
    end
  end

  def install
    bin.install "opencode"
  end
end
