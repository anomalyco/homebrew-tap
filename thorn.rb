class Thorn < Formula
  desc "Package manager and build system with JavaScript recipes"
  homepage "https://github.com/anomalyco/thorn"
  version "0.3.13"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.13/thorn-0.3.13-macos-arm64.tar.gz"
    sha256 "345407cc1564a54c43a74419bf4b3dd4f0a7adf934091f1140dbd578c8d14240"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/anomalyco/thorn/releases/download/v0.3.13/thorn-0.3.13-linux-x64.tar.gz"
    sha256 "a6ef3e26ff31f70712c59eca9236dcf2266205dfa78abf115f573bf0d1605e3f"
  end

  def install
    bin.install "thorn"
  end

  test do
    assert_equal "thorn #{version}", shell_output("#{bin}/thorn --version").strip
    assert_match "16.0.0", shell_output("#{bin}/thorn versions ripgrep")
  end
end
