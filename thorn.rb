class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.11"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.11/thorn-0.3.11-macos-arm64.tar.gz"
    sha256 "3de2270c458d1d1a9101ad69ab0cc8068807912c6fdfb2d690fe60e69fa61234"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.11/thorn-0.3.11-linux-x64.tar.gz"
    sha256 "56b15932772b8751ac0b9461e51760778bb4f09dd3cdc2f81640a3d5732e2080"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
