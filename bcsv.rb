class Bcsv < Formula
  desc "CSV and TSV tool to count, select, filter and rewrite tables, in safe Blood"
  homepage "https://blood-lang.org/bcsv"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bcsv/files/380b14cd9c5bdb16c53ca6564516753bd97ffd3a98d26edcbc34f46fd14676e8/bcsv-0.1.3-macos-arm64.tar.gz"
      sha256 "380b14cd9c5bdb16c53ca6564516753bd97ffd3a98d26edcbc34f46fd14676e8"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bcsv/files/380b14cd9c5bdb16c53ca6564516753bd97ffd3a98d26edcbc34f46fd14676e8/bcsv-0.1.3-macos-arm64.tar.gz"
      sha256 "380b14cd9c5bdb16c53ca6564516753bd97ffd3a98d26edcbc34f46fd14676e8"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/c2a8d0486c6102f3c6293af69810369d9e0a6783c7f0c6f99878be0037cbc36a/bcsv-0.1.3-linux-arm64.tar.gz"
      sha256 "c2a8d0486c6102f3c6293af69810369d9e0a6783c7f0c6f99878be0037cbc36a"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bcsv/files/49186f32b2f9a02099d48db4cfa400084dfccde5af4890a33d19b8f0e632ee97/bcsv-0.1.3-linux-x64.tar.gz"
        sha256 "49186f32b2f9a02099d48db4cfa400084dfccde5af4890a33d19b8f0e632ee97"
      else
        url "https://anoma.ly/release/bcsv/files/3476923fdf0811d6b7bddbf4cb36fbbd39c32fa3ed39ede7bf37ed7985dbf722/bcsv-0.1.3-linux-x64-baseline.tar.gz"
        sha256 "3476923fdf0811d6b7bddbf4cb36fbbd39c32fa3ed39ede7bf37ed7985dbf722"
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
