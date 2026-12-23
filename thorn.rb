class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.12"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.12/thorn-0.3.12-macos-arm64.tar.gz"
    sha256 "5b9e1ee39356468630dffcb01616222ad63c0e895611ac6699ecb89022e79bdd"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.12/thorn-0.3.12-linux-x64.tar.gz"
    sha256 "c290b4493293f2e9c091b53e8c08006ab1498892f24bfc0da65ca3350b4159e6"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
