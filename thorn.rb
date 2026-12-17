class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.5"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.5/thorn-0.3.5-macos-arm64.tar.gz"
    sha256 "93fc44d5ecd43258b8592699dae3d79f3aead870da5f71af00aae5baf90383ef"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.5/thorn-0.3.5-linux-x64.tar.gz"
    sha256 "f8bed4ee757b7b1b335aa0367678e6fab7af35057799a360c6c81896a4ea4424"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
