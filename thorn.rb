class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.4"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.4/thorn-0.3.4-macos-arm64.tar.gz"
    sha256 "41d3c790fb38f8afc9c51e31d5689679431cfc1b9c7f477392e2353db85a14a8"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.4/thorn-0.3.4-linux-x64.tar.gz"
    sha256 "f748582bb7e2a31cb34e220b4787a4d815c0110d46aabef49129cd32cf7e9148"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
