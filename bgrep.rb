# typed: false
# frozen_string_literal: true

class Bgrep < Formula
  desc "Fast recursive search tool written in Blood, drop-in compatible with ripgrep"
  homepage "https://blood-lang.org/bgrep"
  version "0.1.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bgrep/v0.1.5/bgrep-0.1.5-macos-arm64.tar.gz"
      sha256 "c00d4b65fb5f66174c34da50701f130a574ac0f47bb6280160b7cd502aebfa3e"

      def install
        bin.install "bgrep"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bgrep/v0.1.5/bgrep-0.1.5-linux-x86_64.tar.gz"
        sha256 "4eec0ced9daf6b7dac0f03060a02057b9d1a95f3db53455a6477c024c7ae63d3"
      else
        url "https://blood-lang.org/releases/bgrep/v0.1.5/bgrep-0.1.5-linux-x86_64-baseline.tar.gz"
        sha256 "388688fe2ff277c3d440ce192c591d8265a5bd3edacef62d1329d41501a4ba74"
      end

      def install
        bin.install "bgrep"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bgrep/v0.1.5/bgrep-0.1.5-linux-arm64.tar.gz"
      sha256 "65541948f5bc4af18428dfcbf0451ba72f98cf4157ffb8f6175fe7f24188a6bf"

      def install
        bin.install "bgrep"
      end
    end
  end

  test do
    assert_match "bgrep #{version}", shell_output("#{bin}/bgrep --version")
  end
end