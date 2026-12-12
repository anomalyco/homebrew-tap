# typed: false
# frozen_string_literal: true

class BloodTools < Formula
  desc "Fast drop-in Unix CLI tools & PATH shim switcher written in safe Blood (bgrep, bfd, bdu, bjq, bawk)"
  homepage "https://blood-lang.org"
  version "0.2.0"
  license "MIT"

  depends_on "anomalyco/tap/bawk"
  depends_on "anomalyco/tap/bdu"
  depends_on "anomalyco/tap/bfd"
  depends_on "anomalyco/tap/bgrep"
  depends_on "anomalyco/tap/bjq"

  on_macos do
    if Hardware::CPU.arm?
      url "https://blood-lang.org/releases/blood-tools/v0.2.0/blood-tools-0.2.0-macos-arm64.tar.gz"
      sha256 "63c5a5765ef1847f95c499aa370a7d18fc9eab59935908a6d5c3c1e6873fd03c"

      def install
        bin.install "blood-tools"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://blood-lang.org/releases/blood-tools/v0.2.0/blood-tools-0.2.0-linux-arm64.tar.gz"
      sha256 "e9c29c2a842d753bac059e9839947cc50ff3741e878793fd08370c1107887a8f"

      def install
        bin.install "blood-tools"
      end
    elsif Hardware::CPU.intel?
      if Hardware::CPU.avx2?
        url "https://blood-lang.org/releases/blood-tools/v0.2.0/blood-tools-0.2.0-linux-x86_64.tar.gz"
        sha256 "d9e594e13fe907ee32ee8f63393f94ca3efefef0123599c12b1f033a55841199"
      else
        url "https://blood-lang.org/releases/blood-tools/v0.2.0/blood-tools-0.2.0-linux-x86_64-baseline.tar.gz"
        sha256 "c725c78a6db08f48ca5ea067e063368095369ce82f33e514a53f746a0673c8c4"
      end

      def install
        bin.install "blood-tools"
      end
    end
  end

  def caveats
    <<~EOS
      Enable drop-in PATH shims (rg, fd, du, jq, awk) for your shell & coding agents:
        blood-tools shim

      Check status or remove shims anytime:
        blood-tools status
        blood-tools unshim
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood-tools --version")
  end
end