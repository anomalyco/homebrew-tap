class Bgrep < Formula
  desc "Drop-in ripgrep replacement written in safe Blood"
  homepage "https://blood-lang.org/bgrep"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://anoma.ly/release/bgrep/files/21802c916e1a6f72baa7d2b2b4aa82329185d40fab5239126895369ee9f61b8b/bgrep-0.1.8-macos-arm64.tar.gz"
      sha256 "21802c916e1a6f72baa7d2b2b4aa82329185d40fab5239126895369ee9f61b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://anoma.ly/release/bgrep/files/e4a9773ad887de859abb35ad0ce38fafc0c584dc84e7581c0f87bf1a1509d541/bgrep-0.1.8-linux-arm64.tar.gz"
      sha256 "e4a9773ad887de859abb35ad0ce38fafc0c584dc84e7581c0f87bf1a1509d541"
    end
    on_intel do
      if Hardware::CPU.avx2?
        url "https://anoma.ly/release/bgrep/files/4fe6252c41e20116f3f016dab9b759af94081f88331851fa51d683056a93aa36/bgrep-0.1.8-linux-x64.tar.gz"
        sha256 "4fe6252c41e20116f3f016dab9b759af94081f88331851fa51d683056a93aa36"
      else
        url "https://anoma.ly/release/bgrep/files/18e74a60bdf9741da05b5b43bcf073892340c6789654589c46ee88a8243d76db/bgrep-0.1.8-linux-x64-baseline.tar.gz"
        sha256 "18e74a60bdf9741da05b5b43bcf073892340c6789654589c46ee88a8243d76db"
      end
    end
  end

  def install
    bin.install "bgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bgrep --version")
  end
end
