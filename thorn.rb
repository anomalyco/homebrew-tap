class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.6"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.6/thorn-0.3.6-macos-arm64.tar.gz"
    sha256 "c416e4e6443bfc3a6793bf6bad44a8c40d636eb1e62ef7c1ed14843e56fba3ea"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.6/thorn-0.3.6-linux-x64.tar.gz"
    sha256 "24dabf4925c554151ef566b433a662e48e1b840de927bee7ed2a0d40d0632716"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
