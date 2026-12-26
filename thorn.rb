class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.15"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.15/thorn-0.3.15-macos-arm64.tar.gz"
    sha256 "92da8d0116f2994f5904b463113b1160d0a22dd50b4fe5b1242f17b8444ab56b"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.15/thorn-0.3.15-linux-x64.tar.gz"
    sha256 "d8e01236f9551206cd42074255735195b0f05c5ca7e0b5e58d6dfa4f3cee79e9"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
