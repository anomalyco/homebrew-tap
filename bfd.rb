# typed: false
# frozen_string_literal: true

class Bfd < Formula
  desc "Drop-in parallel fd file finder written in safe Blood"
  homepage "https://blood-lang.org/bfd"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bfd/v0.1.1/bfd-0.1.1-macos-arm64.tar.gz"
      sha256 "427c58d968ad01bad1c883ff651a96b81875cea4e1407c4101475990671b61b8"

      def install
        bin.install "bfd"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bfd/v0.1.1/bfd-0.1.1-linux-arm64.tar.gz"
      sha256 "04186d139f911589c37975c958c118f80506925fda9ec9bbe6c501729b4644d3"

      def install
        bin.install "bfd"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bfd/v0.1.1/bfd-0.1.1-linux-x86_64.tar.gz"
        sha256 "ae0ea0f2b1e66aa49a3916921661da02a0a831a74c3cd6beea72c231ac3246f0"
      else
        url "https://blood-lang.org/releases/bfd/v0.1.1/bfd-0.1.1-linux-x86_64-baseline.tar.gz"
        sha256 "7af863b420ce3b0b7190e19fdf545dcfa81d7f2f59320b8a8043bc724d723c8c"
      end

      def install
        bin.install "bfd"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfd --version")
  end
end
