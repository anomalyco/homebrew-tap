# typed: false
# frozen_string_literal: true

class Bawk < Formula
  desc "Fast POSIX awk written in safe Blood"
  homepage "https://blood-lang.org/bawk"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bawk/v0.1.1/bawk-0.1.1-macos-arm64.tar.gz"
      sha256 "769563443294f135e85c322ff4a4e6b79a1f6188ca4f543e85c234d59cece025"

      def install
        bin.install "bawk"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bawk/v0.1.1/bawk-0.1.1-linux-arm64.tar.gz"
      sha256 "0901611f1458dee32495c1066779bf5f1b74588948dfce0a4f5b94f6519cfc8d"

      def install
        bin.install "bawk"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bawk/v0.1.1/bawk-0.1.1-linux-x86_64.tar.gz"
        sha256 "c2a4655fe068348097517b8de778aaa184991a11551be54f61d077c5bee9faa1"
      else
        url "https://blood-lang.org/releases/bawk/v0.1.1/bawk-0.1.1-linux-x86_64-baseline.tar.gz"
        sha256 "d811d127d51830664fe3a366c9a8943dde49625a77b6d51809f9168343b9a0a4"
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
