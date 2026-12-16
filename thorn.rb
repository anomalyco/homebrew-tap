class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.3"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.3/thorn-0.3.3-macos-arm64.tar.gz"
    sha256 "d9fdbb481337e53005664240898e6ac979dc9c267536631ecf56ad55b2d9f3f6"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.3/thorn-0.3.3-linux-x64.tar.gz"
    sha256 "c4cde545f70a96470b6384114849688a0e4abd67749c0eb88fc18a7eaac96140"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
