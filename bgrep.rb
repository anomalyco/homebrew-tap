# typed: false
# frozen_string_literal: true

class Bgrep < Formula
  desc "Drop-in ripgrep replacement written in safe Blood"
  homepage "https://blood-lang.org/bgrep"
  version "0.1.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bgrep/v0.1.7/bgrep-0.1.7-macos-arm64.tar.gz"
      sha256 "703ec8375514d3df9766e55b6d1fb4808be2fe4a436f2adfa0be6fab77621880"

      def install
        bin.install "bgrep"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bgrep/v0.1.7/bgrep-0.1.7-linux-arm64.tar.gz"
      sha256 "43a42d64d1d865c31e8c68d7f28cbd7e5e68468a47aa822eaf2ba8f5c8079907"

      def install
        bin.install "bgrep"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bgrep/v0.1.7/bgrep-0.1.7-linux-x86_64.tar.gz"
        sha256 "586cddd2dbc54117ced66a79bc00991a5af8ebf37966ae2d01c52ecd222769fe"
      else
        url "https://blood-lang.org/releases/bgrep/v0.1.7/bgrep-0.1.7-linux-x86_64-baseline.tar.gz"
        sha256 "a90b04b757c5e06066c7af1ce5783b796010681f3ec817fd2c4b42e4e2b57d59"
      end

      def install
        bin.install "bgrep"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgrep --version")
  end
end
