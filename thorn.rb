class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.9"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.9/thorn-0.3.9-macos-arm64.tar.gz"
    sha256 "798d4197c0ed643baa46e0042c0de0b6c47ce14e9a21fa60198a42d885f88fb2"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.9/thorn-0.3.9-linux-x64.tar.gz"
    sha256 "5ceeaced8a63bdb1a9b1993837beda331dd2a936660371c3a00e46ac7a8d21ee"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
