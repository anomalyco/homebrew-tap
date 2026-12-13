class Bfd < Formula
  desc "Drop-in parallel fd file finder written in safe Blood"
  homepage "https://blood-lang.org/bfd"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bfd/files/14a2180fcb3717808add26e0047381e4e405d11b473409e86dae1d7cd5e193ce/bfd-0.1.4-macos-arm64.tar.gz"
      sha256 "14a2180fcb3717808add26e0047381e4e405d11b473409e86dae1d7cd5e193ce"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bfd/files/d1e79ee21b3b688f3da482494bac02703f32db28eccdb7659d7eb0bbb4fab410/bfd-0.1.4-linux-arm64.tar.gz"
      sha256 "d1e79ee21b3b688f3da482494bac02703f32db28eccdb7659d7eb0bbb4fab410"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bfd/files/5e6a1cdb33c1654ecd6cceb8a80e1d485db33a93dc85f215a3b8507a887e7fda/bfd-0.1.4-linux-x64.tar.gz"
        sha256 "5e6a1cdb33c1654ecd6cceb8a80e1d485db33a93dc85f215a3b8507a887e7fda"
      else
        url "https://anoma.ly/release/bfd/files/f9b83b13cd319b34012509fdfa6c45577c85cfb5a29e2bee7b5b6f71c665f03f/bfd-0.1.4-linux-x64-baseline.tar.gz"
        sha256 "f9b83b13cd319b34012509fdfa6c45577c85cfb5a29e2bee7b5b6f71c665f03f"
      end
    end
  end

  def install
    bin.install "bfd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bfd --version")
  end
end
