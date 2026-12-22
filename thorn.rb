class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.10"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.10/thorn-0.3.10-macos-arm64.tar.gz"
    sha256 "024f001c6f1b97c097f17bf5d0a2929c2e8b08360051a68f136778b122dfe76d"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.10/thorn-0.3.10-linux-x64.tar.gz"
    sha256 "d1387d8ac8b7fbd41a9c75a4b6484f10c05cdce0ddda7bc1d1516a2a18473de5"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
