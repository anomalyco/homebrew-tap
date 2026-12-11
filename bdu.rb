# typed: false
# frozen_string_literal: true

class Bdu < Formula
  desc "Fast disk usage analyzer with streaming TUI written in safe Blood"
  homepage "https://blood-lang.org/bdu"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bdu/v0.1.0/bdu-0.1.0-macos-arm64.tar.gz"
      sha256 "2477fd5a6ec558555fd4b52f103ad305b925fc8a81482c84bcaa98059cc1f260"

      def install
        bin.install "bdu"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bdu/v0.1.0/bdu-0.1.0-linux-arm64.tar.gz"
      sha256 "70771ad37c764f7ede28125fbc2aa0b944eee3b036e75af2882ee23f4ddfb826"

      def install
        bin.install "bdu"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bdu/v0.1.0/bdu-0.1.0-linux-x86_64.tar.gz"
        sha256 "10c0f2ca97f7fecb876169e5326d1999a0f82a3a90ff31ed22f92b582c0932f0"
      else
        url "https://blood-lang.org/releases/bdu/v0.1.0/bdu-0.1.0-linux-x86_64-baseline.tar.gz"
        sha256 "34b4cb7966872e4c305f25c5c25670d0a9ca6a48e338db0cf7303111e4ad7fcc"
      end

      def install
        bin.install "bdu"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdu --version")
  end
end
