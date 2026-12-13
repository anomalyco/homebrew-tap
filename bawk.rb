class Bawk < Formula
  desc "Fast POSIX awk written in safe Blood"
  homepage "https://blood-lang.org/bawk"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bawk/files/afbb1c8eee830362e9102023421f15de0975e145f8cb1c09b03b9af8366673d2/bawk-0.1.2-macos-arm64.tar.gz"
      sha256 "afbb1c8eee830362e9102023421f15de0975e145f8cb1c09b03b9af8366673d2"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bawk/files/b7223cd1b1fb594312a0338154a86e95b0a9485d502b78d2a84e16596f5fa994/bawk-0.1.2-linux-arm64.tar.gz"
      sha256 "b7223cd1b1fb594312a0338154a86e95b0a9485d502b78d2a84e16596f5fa994"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bawk/files/5aeacfffa7cd9cc106bc655383492ae4cb2e57bc38af9b5b1e08debecf736eab/bawk-0.1.2-linux-x64.tar.gz"
        sha256 "5aeacfffa7cd9cc106bc655383492ae4cb2e57bc38af9b5b1e08debecf736eab"
      else
        url "https://anoma.ly/release/bawk/files/c8f568baedc8a732e264abe4e2460114982a794bf815c5e3b71d34a62dd6fb3c/bawk-0.1.2-linux-x64-baseline.tar.gz"
        sha256 "c8f568baedc8a732e264abe4e2460114982a794bf815c5e3b71d34a62dd6fb3c"
      end
    end
  end

  def install
    bin.install "bawk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bawk --version")
  end
end
