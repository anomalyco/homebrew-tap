class Bcsv < Formula
  desc "CSV and TSV tool to count, select, filter and rewrite tables, in safe Blood"
  homepage "https://blood-lang.org/bcsv"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/eb01e61771889842d37fe055439415625e3350121c2ac5480b299d5918cc706b/bcsv-0.1.2-macos-arm64.tar.gz"
      sha256 "eb01e61771889842d37fe055439415625e3350121c2ac5480b299d5918cc706b"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/e2492001ffbc171673a618ec1a80ba1472044fe8fb11792022c673c29cda09aa/bcsv-0.1.2-linux-arm64.tar.gz"
      sha256 "e2492001ffbc171673a618ec1a80ba1472044fe8fb11792022c673c29cda09aa"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bcsv/files/bd1937d4cb363876a37f53ddd440c9b525807aadce7bd27736cb459c81e0a22b/bcsv-0.1.2-linux-x64.tar.gz"
        sha256 "bd1937d4cb363876a37f53ddd440c9b525807aadce7bd27736cb459c81e0a22b"
      else
        url "https://anoma.ly/release/bcsv/files/132eae8e94d100da25589763b5206d032232aa5812e6f6eebb977f1bf505bc2f/bcsv-0.1.2-linux-x64-baseline.tar.gz"
        sha256 "132eae8e94d100da25589763b5206d032232aa5812e6f6eebb977f1bf505bc2f"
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
