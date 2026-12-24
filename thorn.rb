class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.14"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.14/thorn-0.3.14-macos-arm64.tar.gz"
    sha256 "073914c6a9d69cd4befae74214a9b156791e1205a2dbab915099618ecc8dca9f"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.14/thorn-0.3.14-linux-x64.tar.gz"
    sha256 "94f187fe878322de539ce9f6b3345e7c5134b647170033585c8d47e0166295ed"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
