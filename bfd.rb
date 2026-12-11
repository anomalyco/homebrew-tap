# typed: false
# frozen_string_literal: true

class Bfd < Formula
  desc "Drop-in parallel fd file finder written in safe Blood"
  homepage "https://blood-lang.org/bfd"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bfd/v0.1.2/bfd-0.1.2-macos-arm64.tar.gz"
      sha256 "98f58a5f0cd5b16379774e23f280b5c733b6664d188457c47eda6b57d6185a07"

      def install
        bin.install "bfd"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bfd/v0.1.2/bfd-0.1.2-linux-arm64.tar.gz"
      sha256 "c5345c3eaa4f64775d0448458c535bd2e4873c5e5d24878a80ca5e05e8e024da"

      def install
        bin.install "bfd"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bfd/v0.1.2/bfd-0.1.2-linux-x86_64.tar.gz"
        sha256 "6b6a4e77f233bd51406f7d8c147645d8e9d6e4f3ce42e5243d5dc71748a8e1eb"
      else
        url "https://blood-lang.org/releases/bfd/v0.1.2/bfd-0.1.2-linux-x86_64-baseline.tar.gz"
        sha256 "4db5411ac587ff0eb314d0e1d683ceca46796c8e52d0ea0df933fe425297690a"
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
