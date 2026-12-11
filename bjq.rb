# typed: false
# frozen_string_literal: true

class Bjq < Formula
  desc "Streaming jq-compatible JSON processor written in safe Blood"
  homepage "https://blood-lang.org/bjq"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/bjq/v0.1.1/bjq-0.1.1-macos-arm64.tar.gz"
      sha256 "925d9e7f916bc19da97105fc5376711c7f9c6b9102b64bdc4a0285b6b08f550f"

      def install
        bin.install "bjq"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/bjq/v0.1.1/bjq-0.1.1-linux-arm64.tar.gz"
      sha256 "0cdde2d0d8165cd9e4465078700ba9a6cd37ab0f255ae63d45ad14d11d9be26d"

      def install
        bin.install "bjq"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/bjq/v0.1.1/bjq-0.1.1-linux-x86_64.tar.gz"
        sha256 "2b5ce4d23f9c1cf9895bc8fce48fe6d71578040a6929801d09ca5d13f114cab9"
      else
        url "https://blood-lang.org/releases/bjq/v0.1.1/bjq-0.1.1-linux-x86_64-baseline.tar.gz"
        sha256 "d1e54ee9a7af3a09183441ece842d0d402009f4b74042980a74ee575477f2852"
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
