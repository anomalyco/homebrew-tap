# typed: false
# frozen_string_literal: true

class Bjq < Formula
  desc "Streaming jq-compatible JSON processor written in safe Blood"
  homepage "https://blood-lang.org/bjq"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bjq/v0.1.0/bjq-0.1.0-macos-arm64.tar.gz"
      sha256 "44727f76a42e2d29cc163bef2d88ca4c11735c70ad4107d72c50b677c3a371f7"

      def install
        bin.install "bjq"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bjq/v0.1.0/bjq-0.1.0-linux-arm64.tar.gz"
      sha256 "594e49b2c16c79d50aa16d0d7e83e5700553063f47a068c55c77476844f2bb49"

      def install
        bin.install "bjq"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bjq/v0.1.0/bjq-0.1.0-linux-x86_64.tar.gz"
        sha256 "513cd5f34653e7d6742f29df94684cfebbc7720eca196c2b1d0a000e561d875a"
      else
        url "https://blood-lang.org/releases/bjq/v0.1.0/bjq-0.1.0-linux-x86_64-baseline.tar.gz"
        sha256 "30500af5c1469b788882b13a348716e806c085d8338a92fb71d5b010bf0f3908"
      end

      def install
        bin.install "bjq"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bjq --version")
  end
end
