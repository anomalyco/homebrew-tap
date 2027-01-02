class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.18"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.18/thorn-0.3.18-macos-arm64.tar.gz"
    sha256 "70d83723fab76405036951b2ad906802cb13b7cfb1aa2d7e4508082404e1a1fc"
  end

  on_linux do
    on_intel do
      url "https://github.com/anomalyco/thorn/releases/download/v0.3.18/thorn-0.3.18-linux-x64.tar.gz"
      sha256 "2a8f25960b9fbfbad70aae9043873024a12d984d596e776a66d5540ea37ac033"
    end
    on_arm do
      url "https://github.com/anomalyco/thorn/releases/download/v0.3.18/thorn-0.3.18-linux-arm64.tar.gz"
      sha256 "4abed0b23ce01f577ba23fe6138a0e259470a89f38617dfcfa346bcb23840b73"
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
