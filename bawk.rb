class Bawk < Formula
  desc "Fast POSIX awk written in safe Blood"
  homepage "https://blood-lang.org/bawk"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bawk/files/53e2cfe4237aa82b1d48040359350444972c93647f7a2e1882a1dc112965d5af/bawk-0.1.1-macos-arm64.tar.gz"
      sha256 "53e2cfe4237aa82b1d48040359350444972c93647f7a2e1882a1dc112965d5af"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bawk/files/bc77132b4dd0be7a8e9174ca2f15092733093e243653183cd462f38d157c1bb0/bawk-0.1.1-linux-arm64.tar.gz"
      sha256 "bc77132b4dd0be7a8e9174ca2f15092733093e243653183cd462f38d157c1bb0"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bawk/files/10098c9b18ef34430bd10f9feedf223e72fbbac734c7f6b873ab47a50571b8e7/bawk-0.1.1-linux-x64.tar.gz"
        sha256 "10098c9b18ef34430bd10f9feedf223e72fbbac734c7f6b873ab47a50571b8e7"
      else
        url "https://anoma.ly/release/bawk/files/6e9f7dabe571860dd252eeec56b997b0aeec988f9e37d87f698abdb2f0ad204f/bawk-0.1.1-linux-x64-baseline.tar.gz"
        sha256 "6e9f7dabe571860dd252eeec56b997b0aeec988f9e37d87f698abdb2f0ad204f"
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
