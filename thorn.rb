class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.17"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.17/thorn-0.3.17-macos-arm64.tar.gz"
    sha256 "58270fe3fb33e310f69fafaf15783db8f723d47ec72cb09f6f0644915460611b"
  end

  on_linux do
    on_intel do
      url "https://github.com/anomalyco/thorn/releases/download/v0.3.17/thorn-0.3.17-linux-x64.tar.gz"
      sha256 "ee119c1e33a457f78c67d88e27e88cc2e0791bf9e9f9fd18119ec7fe60f94c70"
    end
    on_arm do
      url "https://github.com/anomalyco/thorn/releases/download/v0.3.17/thorn-0.3.17-linux-arm64.tar.gz"
      sha256 "2d36e8a12e9abe447819e2cac5ea767c10625f1c01f9a5a77a2cbcb3d42447d8"
    end
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
