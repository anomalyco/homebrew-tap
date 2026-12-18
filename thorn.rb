class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.8"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.8/thorn-0.3.8-macos-arm64.tar.gz"
    sha256 "321fc3975a3a1149ab71bfbdf653fa8ecdd65486986685c3b45f03e2d2025ab0"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.8/thorn-0.3.8-linux-x64.tar.gz"
    sha256 "9d736bf4199cd9797a7e51a10bbac35b0ef353d3dc6c8fe8109d63ac897304a8"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
