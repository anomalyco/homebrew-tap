# typed: false
# frozen_string_literal: true

class OpencodeV2 < Formula
  desc "OpenCode V2 - the AI coding agent for the terminal"
  homepage "https://github.com/anomalyco/opencode"
  version "2.5.0"
  license "MIT"

  depends_on "ripgrep"
  conflicts_with "opencode", because: "both install an opencode binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.5.0/opencode-darwin-arm64.zip"
      sha256 "992307bd3be830513e7b4825865e2b73b26f246231aec5fe13f21f09297744e8"
    else
      url "https://opencode.ai/files/bin/2.5.0/opencode-darwin-x64-baseline.zip"
      sha256 "d549d637749691c433ecc1f5da9c8105d5a60b846bcf8026d250a5334496cbcb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://opencode.ai/files/bin/2.5.0/opencode-linux-arm64.tar.gz"
      sha256 "23ca0076a63c187405eb16a659cb4de319200b16d022915baa84fda5f759836c"
    else
      url "https://opencode.ai/files/bin/2.5.0/opencode-linux-x64-baseline.tar.gz"
      sha256 "2f98ccdfaeb230b02cefc2088cf550bd35bc4e25118d1e4def4da953acd3e128"
    end
  end

  def install
    bin.install "opencode"
  end
end
