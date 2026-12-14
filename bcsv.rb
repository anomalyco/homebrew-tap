class Bcsv < Formula
  desc "CSV and TSV tool to count, select, filter and rewrite tables, in safe Blood"
  homepage "https://blood-lang.org/bcsv"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/4ee4debfc4836a1f6ef609519f1cde67977c10e37d9ffe477e65c0b4a1d29e54/bcsv-0.1.1-macos-arm64.tar.gz"
      sha256 "4ee4debfc4836a1f6ef609519f1cde67977c10e37d9ffe477e65c0b4a1d29e54"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/a2bb1ecb4a910eba3aee3a8e1d8c0a21762e73cb9f7dad6c9c6587a67c4e9a24/bcsv-0.1.1-linux-arm64.tar.gz"
      sha256 "a2bb1ecb4a910eba3aee3a8e1d8c0a21762e73cb9f7dad6c9c6587a67c4e9a24"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bcsv/files/7c406ba1682bddc5f6fd7e483db5ba17785f64d66d8dc73261954206bfa426e0/bcsv-0.1.1-linux-x64.tar.gz"
        sha256 "7c406ba1682bddc5f6fd7e483db5ba17785f64d66d8dc73261954206bfa426e0"
      else
        url "https://anoma.ly/release/bcsv/files/e84abfaa72b5d73bc4173fea1522be4a33637922115ea1810eb2e815ad8761ea/bcsv-0.1.1-linux-x64-baseline.tar.gz"
        sha256 "e84abfaa72b5d73bc4173fea1522be4a33637922115ea1810eb2e815ad8761ea"
      end
    end
  end

  def install
    bin.install "bcsv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bcsv --version")
  end
end
