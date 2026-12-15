class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes for Arch Linux"
  homepage "https://github.com/anomalyco/thorn"
  url "https://github.com/anomalyco/thorn/releases/download/v0.1.2/thorn-0.1.2-linux-x64.tar.gz"
  version "0.1.2"
  sha256 "49ebae6935fc8691eae324c9c8ec1330b58697df919f4cd94f8e419a1cae6fea"

  depends_on arch: :x86_64
  depends_on :linux
  depends_on "jq"
  depends_on "zstd"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"thorn"
  end

  def caveats
    "Building packages requires an Arch Linux host with pacman and user namespaces."
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
