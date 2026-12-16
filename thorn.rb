class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.2"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.2/thorn-0.3.2-macos-arm64.tar.gz"
    sha256 "1f7a34e584985e0de32f95e28534da22d0c9c91a7134684606c44c6d542a9db3"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.2/thorn-0.3.2-linux-x64.tar.gz"
    sha256 "023b38f7881390ed6d524456c340be1595245b9025b1289d6da0ba46c15ab65c"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
