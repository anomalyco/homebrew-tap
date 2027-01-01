class Bbat < Formula
  desc "Syntax-highlighting file viewer with git marks and paging, in Blood"
  homepage "https://blood-lang.org"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bbat/files/2912a0959accecd89d34a1b958154697c0a673f1d1519126c4f74bf11172abac/bbat-0.1.0-macos-arm64.tar.gz"
      sha256 "2912a0959accecd89d34a1b958154697c0a673f1d1519126c4f74bf11172abac"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bbat/files/2912a0959accecd89d34a1b958154697c0a673f1d1519126c4f74bf11172abac/bbat-0.1.0-macos-arm64.tar.gz"
      sha256 "2912a0959accecd89d34a1b958154697c0a673f1d1519126c4f74bf11172abac"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bbat/files/a0acce2d5bdf47d43dec8530bdb6782a680fed05bcb2aef74381488e9bc6e699/bbat-0.1.0-linux-arm64.tar.gz"
      sha256 "a0acce2d5bdf47d43dec8530bdb6782a680fed05bcb2aef74381488e9bc6e699"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bbat/files/bb66ba333e431b45270e6586204cd366a5003b733fd97f682f9c6a4b83d6cef8/bbat-0.1.0-linux-x64.tar.gz"
        sha256 "bb66ba333e431b45270e6586204cd366a5003b733fd97f682f9c6a4b83d6cef8"
      else
        url "https://anoma.ly/release/bbat/files/33d3fedb5711a92d859884d625bc4c3256f2dcb05962679132e0fbe841345145/bbat-0.1.0-linux-x64-baseline.tar.gz"
        sha256 "33d3fedb5711a92d859884d625bc4c3256f2dcb05962679132e0fbe841345145"
      end
    end
  end

  def install
    bin.install "bbat"
    prefix.install "THIRD-PARTY-NOTICES.md" if File.exist?("THIRD-PARTY-NOTICES.md")
    prefix.install "UNICODE-LICENSE.txt" if File.exist?("UNICODE-LICENSE.txt")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bbat --version")
  end
end
