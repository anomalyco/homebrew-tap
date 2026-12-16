class Bawk < Formula
  desc "Fast POSIX awk written in safe Blood"
  homepage "https://blood-lang.org/bawk"
  version "0.1.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://anoma.ly/release/bawk/files/d47811d41c48125616fde528cb0f9cc1172ab47b4be0c96d68512afa0ab580ec/bawk-0.1.3-macos-arm64.tar.gz"
      sha256 "d47811d41c48125616fde528cb0f9cc1172ab47b4be0c96d68512afa0ab580ec"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://anoma.ly/release/bawk/files/d47811d41c48125616fde528cb0f9cc1172ab47b4be0c96d68512afa0ab580ec/bawk-0.1.3-macos-arm64.tar.gz"
      sha256 "d47811d41c48125616fde528cb0f9cc1172ab47b4be0c96d68512afa0ab580ec"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bawk/files/b20df5db23c656d6409e9eab7cb9ab3db809fa422fefafe131801a725b668d73/bawk-0.1.3-linux-arm64.tar.gz"
      sha256 "b20df5db23c656d6409e9eab7cb9ab3db809fa422fefafe131801a725b668d73"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bawk/files/49ce3d651b142fc0a16c5d56e4fbb58f33e96eda275df0b1e77d1195aadc63b9/bawk-0.1.3-linux-x64.tar.gz"
        sha256 "49ce3d651b142fc0a16c5d56e4fbb58f33e96eda275df0b1e77d1195aadc63b9"
      else
        url "https://anoma.ly/release/bawk/files/86f0f145f60b89e52e1d0966df0d0439e5c5c9cbc2c9e2ad56c6351d865d8b3e/bawk-0.1.3-linux-x64-baseline.tar.gz"
        sha256 "86f0f145f60b89e52e1d0966df0d0439e5c5c9cbc2c9e2ad56c6351d865d8b3e"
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
