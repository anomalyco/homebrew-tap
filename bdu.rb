class Bdu < Formula
  desc "Fast disk usage analyzer with streaming TUI written in safe Blood"
  homepage "https://blood-lang.org/bdu"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bdu/files/a3f1f9d4e83a440d3d8c7702389dd4c23aa4dc9612bca370152cef70b95b808c/bdu-0.1.1-macos-arm64.tar.gz"
      sha256 "a3f1f9d4e83a440d3d8c7702389dd4c23aa4dc9612bca370152cef70b95b808c"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bdu/files/49f96197631804b044d2c21aeb243f243c2e2559ff3d804d1b280da67b6d755f/bdu-0.1.1-linux-arm64.tar.gz"
      sha256 "49f96197631804b044d2c21aeb243f243c2e2559ff3d804d1b280da67b6d755f"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bdu/files/5afb2a6246469e4057a0acb3e7b986bcff7bc3aff4e171b6f776f14fe7a82c02/bdu-0.1.1-linux-x64.tar.gz"
        sha256 "5afb2a6246469e4057a0acb3e7b986bcff7bc3aff4e171b6f776f14fe7a82c02"
      else
        url "https://anoma.ly/release/bdu/files/9d4875763887e141a9c507ea4c7f121a33640fefab545ee5d0d5ca8e0ecf5255/bdu-0.1.1-linux-x64-baseline.tar.gz"
        sha256 "9d4875763887e141a9c507ea4c7f121a33640fefab545ee5d0d5ca8e0ecf5255"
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
