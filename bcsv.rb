class Bcsv < Formula
  desc "CSV and TSV tool to count, select, filter and rewrite tables, in safe Blood"
  homepage "https://blood-lang.org/bcsv"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/54a83def676486a055a27ea8be0b7e1177cb821855966846eefcd576f3b2c000/bcsv-0.1.0-macos-arm64.tar.gz"
      sha256 "54a83def676486a055a27ea8be0b7e1177cb821855966846eefcd576f3b2c000"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bcsv/files/2320cd5dda4328ecff8a3c553f98252b91c9625b18e48853d79b64e112116c16/bcsv-0.1.0-linux-arm64.tar.gz"
      sha256 "2320cd5dda4328ecff8a3c553f98252b91c9625b18e48853d79b64e112116c16"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bcsv/files/a94feb98f5bcfd197b2b3cf8c3f7ed3e7da9929b1d505c61ca7b4334c7edf173/bcsv-0.1.0-linux-x64.tar.gz"
        sha256 "a94feb98f5bcfd197b2b3cf8c3f7ed3e7da9929b1d505c61ca7b4334c7edf173"
      else
        url "https://anoma.ly/release/bcsv/files/5c5fefc243e1c4c0d7354156d112a6c5bd557298f85ece371b9172fc8c20158e/bcsv-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "5c5fefc243e1c4c0d7354156d112a6c5bd557298f85ece371b9172fc8c20158e"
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
