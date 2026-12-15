class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes for Linux x86-64"
  homepage "https://github.com/anomalyco/thorn"
  url "https://github.com/anomalyco/thorn/releases/download/v0.2.0/thorn-0.2.0-linux-x64.tar.gz"
  version "0.2.0"
  sha256 "84d6124fa7e4ff89ff83d0e59226f4c854055b9d3407ef75089c7a75df05a8ba"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
