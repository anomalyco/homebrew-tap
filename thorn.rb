class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.7"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.7/thorn-0.3.7-macos-arm64.tar.gz"
    sha256 "fdef4337ec16aa3a1a130282a46ea56cd563f77d541c8f3030a3c44c2596ece4"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.7/thorn-0.3.7-linux-x64.tar.gz"
    sha256 "a736d838056d11320482202b52c0276482fdadda4a328e80e17d0c12d65d3944"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
