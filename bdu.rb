class Bdu < Formula
  desc "Fast disk usage analyzer with streaming TUI written in safe Blood"
  homepage "https://blood-lang.org/bdu"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bdu/files/afb874f328fcb589436678f88863ab88ef65749cee2f02a185db68eaa37409d5/bdu-0.1.2-macos-arm64.tar.gz"
      sha256 "afb874f328fcb589436678f88863ab88ef65749cee2f02a185db68eaa37409d5"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdu/files/fa61ebb5d0a6a69c70f9fc0930821cbb99ec336b061316523f905c2bbcfc4cb1/bdu-0.1.2-linux-arm64.tar.gz"
      sha256 "fa61ebb5d0a6a69c70f9fc0930821cbb99ec336b061316523f905c2bbcfc4cb1"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdu/files/c0e1c3e7c899ee83faed80aefb9b3cf700c2ad92bc731b5efed5e81921e72709/bdu-0.1.2-linux-x64.tar.gz"
        sha256 "c0e1c3e7c899ee83faed80aefb9b3cf700c2ad92bc731b5efed5e81921e72709"
      else
        url "https://anoma.ly/release/bdu/files/3584958248c2a4d61c65a00290368b93af52f00f26263a0ecab7161d3b586ff3/bdu-0.1.2-linux-x64-baseline.tar.gz"
        sha256 "3584958248c2a4d61c65a00290368b93af52f00f26263a0ecab7161d3b586ff3"
      end
    end
  end

  def install
    bin.install "bdu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdu --version")
  end
end
