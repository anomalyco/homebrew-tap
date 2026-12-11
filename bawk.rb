# typed: false
# frozen_string_literal: true

class Bawk < Formula
  desc "Fast POSIX awk written in safe Blood"
  homepage "https://blood-lang.org/bawk"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bawk/v0.1.0/bawk-0.1.0-macos-arm64.tar.gz"
      sha256 "40bdad22b68ab45cd7a851bdf979bd577a9bf2ad88a4c01b1003b21875d8a907"

      def install
        bin.install "bawk"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bawk/v0.1.0/bawk-0.1.0-linux-arm64.tar.gz"
      sha256 "c321895a2ccd2942cee9e169bb7ccafc7cd9a1d5194003b0a33478253b6f43af"

      def install
        bin.install "bawk"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bawk/v0.1.0/bawk-0.1.0-linux-x86_64.tar.gz"
        sha256 "bd45fbf0d0788e6ce392f39b6aa2c4740c241c0ea2f2f0ffb81e23eaf07969be"
      else
        url "https://blood-lang.org/releases/bawk/v0.1.0/bawk-0.1.0-linux-x86_64-baseline.tar.gz"
        sha256 "768616097081c330bb018c19ea685488f62b3e43b7ee05990c80c7eda9de6773"
      end

      def install
        bin.install "bawk"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bawk --version")
  end
end
