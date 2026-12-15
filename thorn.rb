class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes for Arch Linux"
  homepage "https://github.com/anomalyco/thorn"
  url "https://github.com/anomalyco/thorn/releases/download/v0.1.1/thorn-0.1.1-linux-x64.tar.gz"
  version "0.1.1"
  sha256 "83e0b1f439296432f59e656122e3aece2369c85b0795605f0b90bba9f49e11c0"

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
