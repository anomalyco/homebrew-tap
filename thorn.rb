class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.0/thorn-0.3.0-macos-arm64.tar.gz"
    sha256 "ec0cf0825c81edcd3aa755b3c9677df8c991f39f20c662cad880893dfaa5d6b1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.0/thorn-0.3.0-linux-x64.tar.gz"
    sha256 "079d54b92747533958f7c060888c9c55b1ed4a9f6f3da864e3a67c817bb50768"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
