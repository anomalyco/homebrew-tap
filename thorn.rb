class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.1"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.1/thorn-0.3.1-macos-arm64.tar.gz"
    sha256 "da1803d649160e6e6af823635acfc8f1327f53fb73342227c06d52a28ef80b11"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.1/thorn-0.3.1-linux-x64.tar.gz"
    sha256 "5347805c09b7a2ee76d1f2812f31f4099d0dd9a063f0468e19093e284cae40d4"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
