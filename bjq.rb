class Bjq < Formula
  desc "Streaming jq-compatible JSON processor written in safe Blood"
  homepage "https://blood-lang.org/bjq"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bjq/files/dc53d9850f5080f86223752cd73cfe3f849d9864a7b925d19a155ba61bd37061/bjq-0.1.1-macos-arm64.tar.gz"
      sha256 "dc53d9850f5080f86223752cd73cfe3f849d9864a7b925d19a155ba61bd37061"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bjq/files/dafdd0d39d5e096682cea2df058cc15fe16807b1e1dd5e530861427d77a1f573/bjq-0.1.1-linux-arm64.tar.gz"
      sha256 "dafdd0d39d5e096682cea2df058cc15fe16807b1e1dd5e530861427d77a1f573"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bjq/files/75450b523559cc7fe5037e5d217056fd839011825a8ca37b7f07d8a00f7a8171/bjq-0.1.1-linux-x64.tar.gz"
        sha256 "75450b523559cc7fe5037e5d217056fd839011825a8ca37b7f07d8a00f7a8171"
      else
        url "https://anoma.ly/release/bjq/files/297a13bbde745e8641748737c7400282a1cd6998e93f7a2ffc32925571bae520/bjq-0.1.1-linux-x64-baseline.tar.gz"
        sha256 "297a13bbde745e8641748737c7400282a1cd6998e93f7a2ffc32925571bae520"
      end
    end
  end

  def install
    bin.install "bjq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bjq --version")
  end
end
