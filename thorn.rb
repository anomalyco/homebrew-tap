class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.16"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.16/thorn-0.3.16-macos-arm64.tar.gz"
    sha256 "dfe32735ccdfbb11368670cde8aacc7126011e5cffd316246b00736c85e98e77"
  end

  on_linux do
    on_intel do
      url "https://github.com/anomalyco/thorn/releases/download/v0.3.16/thorn-0.3.16-linux-x64.tar.gz"
      sha256 "6bc5ba96904e40b0467b27c23c6d11917ee0e24f2fb4d4fd31b66e1c3ae3d2f2"
    end
    on_arm do
      url "https://github.com/anomalyco/thorn/releases/download/v0.3.16/thorn-0.3.16-linux-arm64.tar.gz"
      sha256 "ebe23003b8b5dedb5d30db574f73a225119b657d7e511f06cfbb88f36b6e5df7"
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
