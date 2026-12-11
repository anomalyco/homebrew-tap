# typed: false
# frozen_string_literal: true

class Bdu < Formula
  desc "Fast disk usage analyzer with streaming TUI written in safe Blood"
  homepage "https://blood-lang.org/bdu"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bdu/v0.1.1/bdu-0.1.1-macos-arm64.tar.gz"
      sha256 "a38e2f7dbdbd5981c7fcfeecd1b9e95b36fbba3410e3356ab765a8fdd3b3203e"

      def install
        bin.install "bdu"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bdu/v0.1.1/bdu-0.1.1-linux-arm64.tar.gz"
      sha256 "078f9fe417faf4319e95432f9f8f04b51c0883d63dbf4e1b01708f351644f2ca"

      def install
        bin.install "bdu"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bdu/v0.1.1/bdu-0.1.1-linux-x86_64.tar.gz"
        sha256 "13c41889e174d4af535f68ee242743371cfec0dd9f0cbc567d53140a65ca7f78"
      else
        url "https://blood-lang.org/releases/bdu/v0.1.1/bdu-0.1.1-linux-x86_64-baseline.tar.gz"
        sha256 "5879248182be54f8ea2aa17616d3e53dd4891d4c562f17df71a803e68275e59d"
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
