class Bcsv < Formula
  desc "CSV and TSV tool to count, select, filter and rewrite tables, written in Blood"
  homepage "https://blood-lang.org"
  version "0.1.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bcsv/files/5f3cf8bcad0bc94d35fabf2efcd9efabdaad8df5b2a663357800df61adb6f72e/bcsv-0.1.4-macos-arm64.tar.gz"
      sha256 "5f3cf8bcad0bc94d35fabf2efcd9efabdaad8df5b2a663357800df61adb6f72e"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bcsv/files/5f3cf8bcad0bc94d35fabf2efcd9efabdaad8df5b2a663357800df61adb6f72e/bcsv-0.1.4-macos-arm64.tar.gz"
      sha256 "5f3cf8bcad0bc94d35fabf2efcd9efabdaad8df5b2a663357800df61adb6f72e"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/f1940d0a0c7584158e37094ec94c309fb4e3fae73bbfa7e5f768669e8d6f29bc/bcsv-0.1.4-linux-arm64.tar.gz"
      sha256 "f1940d0a0c7584158e37094ec94c309fb4e3fae73bbfa7e5f768669e8d6f29bc"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bcsv/files/65ab830c1387baa7f7b12dc72f1608c9253b39de1130de6515dfd72840af5651/bcsv-0.1.4-linux-x64.tar.gz"
        sha256 "65ab830c1387baa7f7b12dc72f1608c9253b39de1130de6515dfd72840af5651"
      else
        url "https://anoma.ly/release/bcsv/files/4dac793292acf7b2ad14a048604a5392428cffd4200c9e35db797c50441f4854/bcsv-0.1.4-linux-x64-baseline.tar.gz"
        sha256 "4dac793292acf7b2ad14a048604a5392428cffd4200c9e35db797c50441f4854"
      end
    end
  end

  def install
    bin.install "bcsv"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bcsv --version")
  end
end
